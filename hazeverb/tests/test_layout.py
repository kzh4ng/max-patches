"""Geometry and wiring of the generated patches. Text size is estimated, not rendered by Max."""
import json, math, os, subprocess, sys, tempfile, unittest
from dsp import translate

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
PATCHES = ["hazeverb.maxpat", "hazeverb-m4l.maxpat"]
CONTROLS = {"live.dial", "live.tab", "live.text", "textbutton", "ezadc~", "ezdac~", "toggle"}

def load(name, root=ROOT):
    with open(os.path.join(root, name)) as f:
        return json.load(f)["patcher"]

def overlaps(boxes, key):
    out = []
    for i, a in enumerate(boxes):
        x, y, w, h = a[key]
        for b in boxes[i+1:]:
            X, Y, W, H = b[key]
            if x < X+W and X < x+w and y < Y+H and Y < y+h:
                out.append((a["id"], b["id"]))
    return out

class Layout(unittest.TestCase):
    def each(self):
        out = []
        for name in PATCHES:
            p = load(name)
            boxes = [b["box"] for b in p["boxes"]]
            out.append((name, p, boxes, [b for b in boxes if b.get("presentation")]))
        return out

    def test_every_control_is_in_presentation(self):
        for name, p, boxes, shown in self.each():
            with self.subTest(patch=name):
                self.assertEqual(p.get("openinpresentation"), 1)
                self.assertEqual([b["id"] for b in boxes if b["maxclass"] in CONTROLS and not b.get("presentation")], [])

    def test_no_plumbing_in_presentation(self):
        for name, p, boxes, shown in self.each():
            with self.subTest(patch=name):
                self.assertEqual([b["id"] for b in shown if b["maxclass"] == "newobj"], [])

    def test_nothing_overlaps(self):
        for name, p, boxes, shown in self.each():
            with self.subTest(patch=name):
                self.assertEqual(overlaps(shown, "presentation_rect"), [])
                self.assertEqual(overlaps([b for b in boxes if not b.get("hidden")], "patching_rect"), [])

    def test_fits_the_window_or_device(self):
        for name, p, boxes, shown in self.each():
            with self.subTest(patch=name):
                max_w, max_h = (p["rect"][2], 169) if "m4l" in name else (1060, 800)
                for b in shown:
                    x, y, w, h = b["presentation_rect"]
                    self.assertTrue(x >= 0 and y >= 0 and x+w <= max_w and y+h <= max_h, b["id"])

    def test_text_is_unlikely_to_be_clipped(self):
        for name, p, boxes, shown in self.each():
            with self.subTest(patch=name):
                for b in shown:
                    if b["maxclass"] == "comment":
                        size = b.get("fontsize", 12)
                        w, h = b["presentation_rect"][2:]
                        lines = math.ceil(len(b["text"]) * size * 0.5 / w)
                        self.assertGreaterEqual(h, lines * size * 1.15, b["id"])

    def test_every_message_to_the_dsp_names_a_parameter(self):
        params = set(translate()[1])
        for name, p, boxes, shown in self.each():
            with self.subTest(patch=name):
                sent = {b["text"].split()[1] for b in boxes if b.get("text", "").startswith("prepend ")}
                self.assertEqual(sent - params, set())

    def test_patch_files_match_the_sources(self):
        with tempfile.TemporaryDirectory() as out:
            subprocess.run([sys.executable, os.path.join(ROOT, "tools", "build_patches.py")],
                           env={**os.environ, "HAZEVERB_OUT": out}, check=True)
            for name in PATCHES + ["hazeverb.gendsp"]:
                self.assertEqual(load(name, out), load(name),
                                 f"{name} is stale or hand-edited: run tools/build_patches.py")
