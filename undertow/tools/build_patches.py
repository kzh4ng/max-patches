"""Writes undertow.gendsp and both patches from undertow.genexpr. Edit this, not the patch files."""
import copy, json, os
SRC = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
OUT = os.environ.get("PATCH_OUT", SRC)
SIG = ["signal", "signal"]
with open(os.path.join(SRC, "undertow.genexpr")) as f:
    CODE = f.read()

def B(i, cls, x, y, w, h, ins, outs, text=None, **kw):
    b = {"id": i, "maxclass": cls, "patching_rect": [x, y, w, h], "numinlets": ins, "numoutlets": outs}
    if outs: b["outlettype"] = [""] * outs
    if text is not None: b["text"] = text
    b.update(kw)
    return {"box": b}
def L(a, o, b, i=0): return {"patchline": {"source": [a, o], "destination": [b, i]}}
def patcher(ns, boxes, lines, w, h):
    ids = {b["box"]["id"]: b["box"] for b in boxes}
    assert len(ids) == len(boxes), "duplicate id"
    for l in lines:
        (a, o), (b, i) = l["patchline"]["source"], l["patchline"]["destination"]
        assert o < ids[a]["numoutlets"] and i < ids[b]["numinlets"], (a, o, b, i)
    return {"patcher": {"fileversion": 1, "appversion": {"major": 8, "minor": 5, "revision": 0, "architecture": "x64", "modernui": 1},
            "classnamespace": ns, "rect": [40, 70, w, h], "boxes": boxes, "lines": lines}}
def save(name, data):
    with open(os.path.join(OUT, name), "w") as f:
        json.dump(data, f, indent=1)

save("undertow.gendsp", patcher("dsp.gen",
    [B("in1", "newobj", 20, 20, 40, 22, 0, 1, "in 1"), B("in2", "newobj", 300, 20, 40, 22, 0, 1, "in 2"),
     B("code", "codebox", 20, 60, 820, 600, 2, 2, code=CODE, fontname="Menlo", fontsize=11),
     B("o1", "newobj", 20, 680, 50, 22, 1, 0, "out 1"), B("o2", "newobj", 300, 680, 50, 22, 1, 0, "out 2")],
    [L("in1", 0, "code", 0), L("in2", 0, "code", 1), L("code", 0, "o1"), L("code", 1, "o2")], 900, 760))

HELP = {
"p_rate": "rate: How often the pitch drifts to a new random spot, from about every 4 s to 25 times a second.",
"p_damp": "damp: How slowly it gets there. Low is sudden, high is a slow lean. High rate and high damp together nearly cancel out, as on the pedal.",
"p_depth": "depth: How far the delay time moves. Weighted toward subtle: less is more.",
"p_lpg": "lpg: How much your playing opens the low-pass filter. Low is dark, chokes quiet notes and shortens sustain. High is brighter and shows more hiss.",
"p_mix": "mix: Fully right is vibrato. Back it off to add dry signal and get chorus. Slow, high-damp movement is only heard with some dry in.",
"volume": "volume: Output level. Unity at noon, +12 dB at full.",
"boost": "boost: +6 dB into the preamp, which rounds off when pushed. On by default, as on the pedal.",
"pad": "pad: -6 dB for line-level sources. On by default here (off on the pedal), because Ableton is line level. Turn it off for more drive or a quiet guitar.",
"lpgadj": "lpg adjust: The filter's resting frequency, 80 Hz to 1.2 kHz. Set it with mix full, lpg and depth at zero.",
"hiss": "hiss: Noise from the delay chip, heard as the filter opens. Extra: not a control on the pedal.",
"iomode": "routing: mono is the pedal. stereo moves both sides together. wide gives each side its own random drift. Stereo and wide are extras.",
"fxbypass": "bypass: Your clean input passes straight through.",
}
boxes, lines = [], []
def param(n, short, **v):
    return {"saved_attribute_attributes": {"valueof": {"parameter_longname": n, "parameter_shortname": short,
            "parameter_initial_enable": 1, **v}}, "parameter_enable": 1, "varname": n,
            "annotation_name": short, "annotation": HELP[n]}
def send(n, x, y):
    boxes.append(B(n + "_m", "newobj", x, y, 118, 22, 1, 1, f"prepend {n}"))
    lines.extend([L(n, 0, n + "_m"), L(n + "_m", 0, "gen")])
def dial(n, short, x, y, init):
    boxes.append(B(n, "live.dial", x, y, 56, 48, 1, 2, **param(n, short, parameter_type=0, parameter_mmin=0.0,
                 parameter_mmax=1.0, parameter_unitstyle=1, parameter_initial=[init])))
    send(n, x, y + 58)
def toggle(n, short, x, y, init):
    boxes.append(B(n, "live.text", x, y, 90, 22, 1, 2, text=short, texton=short, **param(n, short, parameter_type=2,
                 parameter_enum=["off", "on"], parameter_mmax=1, parameter_initial=[init])))
    send(n, x, y + 30)
def note(i, x, y, w, text, h=22, **kw):
    boxes.append(B(i, "comment", x, y, w, h, 1, 0, text, **kw))

note("title", 20, 8, 300, "UNDERTOW", h=30, fontsize=20, fontface=1)
note("overview", 20, 44, 700, "A vibrato and chorus that wanders at random instead of cycling. Your signal runs through a short clocked delay whose "
     "speed keeps drifting, then a low-pass filter that opens when you play and closes as notes fade.", h=40)
for k, a in enumerate([("p_rate", "rate", 0.5), ("p_damp", "damp", 0.5), ("p_depth", "depth", 0.5),
                       ("p_lpg", "lpg", 0.6), ("p_mix", "mix", 1.0), ("volume", "volume", 0.5)]):
    dial(a[0], a[1], 20 + k*130, 100, a[2])
dial("lpgadj", "lpg adjust", 20, 200, 0.5)
dial("hiss", "hiss", 150, 200, 0.25)
toggle("boost", "boost", 280, 228, 1)
toggle("pad", "pad", 410, 228, 1)
toggle("fxbypass", "bypass", 540, 228, 0)
boxes.append(B("iomode", "live.tab", 670, 228, 210, 22, 1, 3, num_lines_patching=1, **param("iomode", "routing", parameter_type=2,
             parameter_enum=["mono", "stereo", "wide"], parameter_mmax=2, parameter_initial=[1])))
send("iomode", 670, 258)
boxes.append(B("gen", "newobj", 20, 320, 130, 22, 2, 2, "gen~ undertow", outlettype=SIG))

HEADS = {"h_mod": "MOVEMENT", "h_tone": "TONE AND OUTPUT", "h_in": "INSIDE THE BOX", "h_route": "ROUTING",
         "l_audio": "audio", "l_file": "file"}
for k, (i, t) in enumerate(HEADS.items()):
    note(i, 20 + k*145, 470, 140, t, fontface=1)
note("g_head", 960, 8, 300, "CONTROLS", fontface=1)
TRY = ("Try: tape wobble, all as loaded. Drifting chorus: damp 0.85, depth 0.9, mix 0.5. "
       "Nervous: rate 0.75, damp 0.2, depth 0.5. Choked and dark: lpg 0.2.")
y = 36
for n, t in list(HELP.items()) + [("try", TRY)]:
    h = 15 * (1 + len(t)//58) + 6
    note("g_" + n, 960, y, 390, t, h=h, fontsize=11)
    y += h + 4

def layout_full():
    P = {"title": [16, 6, 220, 30], "overview": [16, 38, 560, 48],
         "l_audio": [16, 100, 44, 22], "adc": [64, 96, 30, 30], "dac": [102, 96, 30, 30],
         "l_file": [156, 100, 30, 22], "open": [190, 100, 44, 22], "loop": [238, 100, 52, 22], "play": [294, 99, 24, 24],
         "l_io": [330, 92, 250, 48],
         "h_mod": [16, 150, 200, 22], "h_tone": [306, 150, 200, 22],
         "h_in": [16, 250, 200, 22], "h_route": [16, 344, 200, 22],
         "lpgadj": [20, 276, 64, 48], "hiss": [106, 276, 56, 48], "boost": [310, 288, 90, 26], "pad": [410, 288, 90, 26],
         "iomode": [20, 370, 240, 26], "fxbypass": [310, 370, 190, 26]}
    for k, n in enumerate(["p_rate", "p_damp", "p_depth"]): P[n] = [20 + k*86, 176, 56, 48]
    for k, n in enumerate(["p_lpg", "p_mix", "volume"]): P[n] = [310 + k*86, 176, 56, 48]
    for b in boxes:
        b = b["box"]
        if b["id"].startswith("g_"):
            x, y, w, h = b["patching_rect"]; P[b["id"]] = [610, y, w, h]
    return P
def layout_device():   # a Max for Live device is only 169 px tall; same knob order as the pedal
    P = {}
    for k, n in enumerate(["p_rate", "p_damp", "p_depth"]): P[n] = [8 + k*58, 8, 50, 48]
    for k, n in enumerate(["p_lpg", "p_mix", "volume"]): P[n] = [8 + k*58, 70, 50, 48]
    P.update({"iomode": [8, 136, 166, 20], "lpgadj": [190, 8, 60, 48], "hiss": [256, 8, 50, 48],
              "boost": [190, 76, 54, 20], "pad": [252, 76, 54, 20], "fxbypass": [190, 136, 116, 20]})
    return P

def build(name, extra_b, extra_l, view, w, h):
    bx = copy.deepcopy(boxes + extra_b)
    missing = set(view) - {b["box"]["id"] for b in bx}
    assert not missing, missing
    for b in bx:
        b = b["box"]
        if b["id"] in view: b["presentation"] = 1; b["presentation_rect"] = view[b["id"]]
    pt = patcher("box", bx, lines + extra_l, w, h)
    pt["patcher"]["openinpresentation"] = 1
    save(name, pt)

build("undertow.maxpat",
    [B("adc", "ezadc~", 180, 320, 45, 45, 1, 2, outlettype=SIG), B("dac", "ezdac~", 20, 380, 45, 45, 2, 0),
     B("open", "message", 250, 320, 40, 22, 2, 1, "open"), B("loop", "message", 300, 320, 48, 22, 2, 1, "loop 1"),
     B("play", "toggle", 360, 320, 24, 24, 1, 1),
     B("sf", "newobj", 250, 360, 75, 22, 2, 3, "sfplay~ 2", outlettype=SIG + ["bang"]),
     B("l_io", "comment", 400, 320, 300, 48, 1, 0,
       "Live input: mic button. File: open, loop 1, then the toggle. Then press the speaker. Use headphones with a mic.", fontsize=11)],
    [L("adc", 0, "gen", 0), L("adc", 1, "gen", 1), L("open", 0, "sf"), L("loop", 0, "sf"), L("play", 0, "sf"),
     L("sf", 0, "gen", 0), L("sf", 1, "gen", 1), L("gen", 0, "dac", 0), L("gen", 1, "dac", 1)], layout_full(), 1020, 640)
build("undertow-m4l.maxpat",
    [B("pin", "newobj", 180, 320, 60, 22, 1, 2, "plugin~", outlettype=SIG), B("pout", "newobj", 20, 380, 60, 22, 2, 2, "plugout~", outlettype=SIG),
     B("l_m4l", "comment", 260, 320, 500, 40, 1, 0,
       "Max for Live: paste into a blank Max Audio Effect, replacing its plugin~ and plugout~, and turn on Open in Presentation.")],
    [L("pin", 0, "gen", 0), L("pin", 1, "gen", 1), L("gen", 0, "pout", 0), L("gen", 1, "pout", 1)], layout_device(), 320, 200)

import sys
sys.path.insert(0, os.path.join(SRC, "..", "shared"))
import amxd
amxd.build(os.environ.get("PATCH_OUT", SRC), "undertow")
