"""Geometry and wiring of the generated patches. Text size is estimated, not rendered by Max."""
import json, math, os, subprocess, sys, tempfile
import amxd
from gensim import translate

CONTROLS = {"live.dial", "live.tab", "live.text", "textbutton", "ezadc~", "ezdac~", "toggle"}

def load(name, root):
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

class LayoutChecks:
    root = name = None
    @property
    def patches(self): return [f"{self.name}.maxpat", f"{self.name}-m4l.maxpat"]

    def each(self):
        out = []
        for name in self.patches:
            p = load(name, self.root)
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

    def test_nothing_shown_is_hidden_on_lock(self):
        for name, p, boxes, shown in self.each():
            with self.subTest(patch=name):
                self.assertEqual([b["id"] for b in shown if b.get("hidden")], [])

    def test_nothing_overlaps(self):
        for name, p, boxes, shown in self.each():
            with self.subTest(patch=name):
                self.assertEqual(overlaps(shown, "presentation_rect"), [])
                self.assertEqual(overlaps(boxes, "patching_rect"), [])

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
        params = set(translate(os.path.join(self.root, self.name + ".genexpr"))[1])
        for name, p, boxes, shown in self.each():
            with self.subTest(patch=name):
                sent = {b["text"].split()[1] for b in boxes if b.get("text", "").startswith("prepend ")}
                self.assertEqual(sent - params, set())

    def test_patch_files_match_the_sources(self):
        with tempfile.TemporaryDirectory() as out:
            subprocess.run([sys.executable, os.path.join(self.root, "tools", "build_patches.py")],
                           env={**os.environ, "PATCH_OUT": out}, check=True)
            for name in self.patches + [self.name + ".gendsp"]:
                self.assertEqual(load(name, out), load(name, self.root),
                                 f"{name} is stale or hand-edited: run tools/build_patches.py")

    def test_ableton_device_is_self_contained(self):
        with open(os.path.join(self.root, self.name + ".amxd"), "rb") as f:
            top = amxd.unpack(f.read())["patcher"]
        boxes = {b["box"]["id"]: b["box"] for b in top["boxes"]}
        gen = boxes["gen"]
        self.assertEqual(gen["text"], "gen~")
        with open(os.path.join(self.root, self.name + ".genexpr")) as f:
            source = f.read()
        self.assertEqual([b["box"]["code"] for b in gen["patcher"]["boxes"] if b["box"]["maxclass"] == "codebox"], [source])
        self.assertEqual(top["openinpresentation"], 1)
        cords = {(tuple(l["patchline"]["source"]), tuple(l["patchline"]["destination"])) for l in top["lines"]}
        for ch in (0, 1):
            self.assertIn((("pin", ch), ("gen", ch)), cords)
            self.assertIn((("gen", ch), ("pout", ch)), cords)

    def test_ableton_device_matches_the_patch(self):
        with open(os.path.join(self.root, self.name + ".amxd"), "rb") as f:
            self.assertEqual(f.read(), amxd.pack({"patcher": load(self.name + "-m4l.maxpat", self.root)},
                                                 {"patcher": load(self.name + ".gendsp", self.root)}),
                             "stale: run tools/build_patches.py")
