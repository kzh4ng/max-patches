"""Packs a generated patch as a Max for Live audio effect with its gen~ code embedded.
Header layout checked against published .amxd devices."""
import copy, json, struct

HEADER = b"ampf" + struct.pack("<I", 4) + b"aaaa" + b"meta" + struct.pack("<II", 4, 1) + b"ptch"   # aaaa = audio effect
PROJECT = {"version": 1, "creationdate": 0, "modificationdate": 0, "viewrect": [0.0, 0.0, 300.0, 500.0],
           "autoorganize": 1, "hideprojectwindow": 1, "showdependencies": 1, "autolocalize": 0,
           "contents": {"patchers": {}}, "layout": {}, "searchpath": {}, "detailsvisible": 0,
           "amxdtype": 1633771873, "readonly": 0, "devpathtype": 0, "devpath": ".", "sortmode": 0, "viewmode": 0}

def pack(patch, gendsp):
    p = copy.deepcopy(patch)
    top = p["patcher"]
    for b in top["boxes"]:
        if b["box"].get("text", "").startswith("gen~"):
            b["box"]["text"] = "gen~"
            b["box"]["patcher"] = copy.deepcopy(gendsp["patcher"])
    rects = [b["box"]["presentation_rect"] for b in top["boxes"] if b["box"].get("presentation")]
    top["devicewidth"] = float(max(r[0] + r[2] for r in rects) + 8)
    top["project"] = copy.deepcopy(PROJECT)
    top["autosave"] = 0
    body = json.dumps(p, indent=1).encode() + b"\n\0"
    return HEADER + struct.pack("<I", len(body)) + body

def unpack(data):
    n = len(HEADER)
    assert data[:n] == HEADER, "not an audio effect header"
    size, = struct.unpack("<I", data[n:n+4])
    assert size == len(data) - n - 4, "wrong length in header"
    return json.loads(data[n+4:].rstrip(b"\0\n"))

def build(folder, name):
    def load(f):
        with open(f"{folder}/{f}") as h:
            return json.load(h)
    with open(f"{folder}/{name}.amxd", "wb") as h:
        h.write(pack(load(f"{name}-m4l.maxpat"), load(f"{name}.gendsp")))
