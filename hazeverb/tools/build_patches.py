# Writes hazeverb.gendsp and both patches from hazeverb.genexpr. Edit this, not the patch files.
import json
import os
SRC=os.path.join(os.path.dirname(os.path.abspath(__file__)),"..")
root=os.environ.get("PATCH_OUT",SRC)
code=open(os.path.join(SRC,"hazeverb.genexpr")).read()
CH=["sunset","night","desert","ocean"]; HZ=["off","low","medium","high","full"]

def patcher(ns,boxes,lines,w,h):
    ids={b["box"]["id"]:b["box"] for b in boxes}
    assert len(ids)==len(boxes),"duplicate id"
    for l in lines:
        (a,o),(b,i)=l["patchline"]["source"],l["patchline"]["destination"]
        assert o<ids[a]["numoutlets"] and i<ids[b]["numinlets"],(a,o,b,i)
    return {"patcher":{"fileversion":1,"appversion":{"major":8,"minor":5,"revision":0,"architecture":"x64","modernui":1},
            "classnamespace":ns,"rect":[40,70,w,h],"boxes":boxes,"lines":lines}}
def B(i,cls,x,y,w,h,ins,outs,text=None,**kw):
    b={"id":i,"maxclass":cls,"patching_rect":[x,y,w,h],"numinlets":ins,"numoutlets":outs}
    if outs: b["outlettype"]=[""]*outs
    if text is not None: b["text"]=text
    b.update(kw); return {"box":b}
def L(a,o,b,i=0): return {"patchline":{"source":[a,o],"destination":[b,i]}}

gb=[B("in1","newobj",20,20,40,22,0,1,"in 1"),B("in2","newobj",300,20,40,22,0,1,"in 2"),
    B("code","codebox",20,60,820,600,2,2,code=code,fontname="Menlo",fontsize=11),
    B("o1","newobj",20,680,50,22,1,0,"out 1"),B("o2","newobj",300,680,50,22,1,0,"out 2")]
gl=[L("in1",0,"code",0),L("in2",0,"code",1),L("code",0,"o1"),L("code",1,"o2")]
json.dump(patcher("dsp.gen",gb,gl,900,760),open(f"{root}/hazeverb.gendsp","w"),indent=1)

HELP={
"pre":"Gap between your note and the first bloom of reverb, up to 250 ms. Does not delay the direct signal.",
"wet":"REVERB. In dry/wet: direct to reverb only. In send and wet send: how much enters the reverb; existing tails keep ringing.",
"decay":"How long the space remembers, about 0.4 to 40 s.",
"drift":"Tape-like pitch movement on your signal and the tail. Off when fully down. Feels different in each character.",
"tone":"Neutral at centre. Left: a low-pass gate follows your playing; fully left fades out playing and haze while the tail rings on. Right: cuts some lows.",
"haze":"Granular layer. off, low and medium add grains, high pushes them forward, full is grains only with your clean signal muted.",
"volume":"Final output level. Not stored in the preset.",
"ingain":"Input gain, 0 to +20 dB.",
"character":"sunset: soft glow. night: overlapping, blurred. desert: immediate attack. ocean: broad and fluid.",
"freeze":"freeze: holds the tail. New notes stay audible but do not enter it. Turns infinite off.",
"infinite":"infinite: the tail sustains and new notes build into it. Overrides decay. Turns freeze off.",
"hazefreeze":"grain freeze: holds the grain memory while everything else stays live.",
"preset":"preset: glides to the saved sound over 1 s, and back again.",
"save":"save preset: stores pre, reverb, decay, drift, tone, haze and character.",
"release":"release all: turns every hold off.",
"fxbypass":"bypass: your clean input passes through.",
"trails":"trails: on lets the tail ring out in bypass, off cuts it.",
"mixmode":"Mix mode: dry/wet for inserts, send keeps the direct level, wet send is for aux sends.",
"iomode":"Routing: mono in/out, mono in with stereo out, or stereo.",
"morph":"Expression: sweeps from the current controls to the saved preset.",
}
boxes=[]; lines=[]
def note(i,x,y,w,text,**kw):
    boxes.append(B(i,"comment",x,y,w,18*kw.get("linecount",1)+4,1,0,text,**kw))
def param(n,**v): return {"saved_attribute_attributes":{"valueof":{"parameter_longname":n,"parameter_shortname":v.pop("short",n),"parameter_initial_enable":1,**v}},"parameter_enable":1,"varname":n}
def hint(n): return {"annotation_name":n,"annotation":HELP[n]} if n in HELP else {}
def to_gen(n,x,y,msg=None):
    m=(msg or n)
    boxes.append(B(n+"_m","newobj",x,y,max(70,7*len(m)+58),22,1,1,f"prepend {m}"))
    lines.append(L(n+"_m",0,"gen"))
def dial(n,x,y,init,label=None):
    boxes.append(B(n,"live.dial",x,y,56,48,1,2,**param(n,short=label or n,parameter_type=0,parameter_mmin=0.0,parameter_mmax=1.0,parameter_unitstyle=1,parameter_initial=[init]),**hint(n)))
def tab(n,x,y,w,items,init):
    boxes.append(B(n,"live.tab",x,y,w,22,1,3,num_lines_patching=1,**param(n,parameter_type=2,parameter_enum=items,parameter_mmax=len(items)-1,parameter_initial=[init]),**hint(n)))
def toggle(n,x,y,label,init=0,w=110):
    boxes.append(B(n,"live.text",x,y,w,22,1,2,text=label,texton=label,**param(n,parameter_type=2,parameter_enum=["off","on"],parameter_mmax=1,parameter_initial=[init]),**hint(n)))

note("title",20,8,900,"HAZEVERB",fontsize=20,fontface=1)
note("overview",20,42,900,"A stereo ambient reverb. A note can stay close, drift out of focus, dissolve into grains or hang in the air while you play on. "
     "Your signal passes through haze (grains), drift and tone, then into the reverb. The mix mode decides how the two are blended.",linecount=3,fontsize=12)

# main knobs
knobs=[("ingain",0.0,"input"),("pre",0.0,"pre"),("wet",0.5,"reverb"),("decay",0.5,"decay"),("drift",0.15,"drift"),("tone",0.5,"tone"),("volume",1.0,"volume")]
for k,(n,init,label) in enumerate(knobs):
    x=20+k*130
    dial(n,x,110,init,label)
    boxes.append(B(n+"_m","newobj",x,165,110,22,1,1,f"prepend {n}")); lines.extend([L(n,0,n+"_m"),L(n+"_m",0,"gen")])

note("l_char",20,205,90,"character"); tab("character",110,205,260,CH,0)
note("l_haze",400,205,50,"haze"); tab("hazesel",450,205,300,HZ,0)
boxes[-1]["box"].update(annotation_name="haze",annotation=HELP["haze"])
to_gen("character",110,235)
boxes.append(B("hz_x","newobj",450,235,50,22,2,1,"* 0.25")); lines.append(L("hazesel",0,"hz_x"))
to_gen("haze",510,235); lines.append(L("hz_x",0,"haze_m"))

note("l_hold",20,275,90,"hold")
for k,(n,label) in enumerate([("freeze","freeze"),("infinite","infinite"),("hazefreeze","grain freeze"),("preset","preset")]):
    toggle(n,110+k*130,275,label)
for k,n in enumerate(["freeze","infinite","hazefreeze"]):
    to_gen(n,110+k*130,305); lines.append(L(n,0,n+"_m"))
# freeze and infinite exclude each other
for a,b,x in (("freeze","infinite",640),("infinite","freeze",730)):
    boxes.extend([B(a+"_sel","newobj",x,305,45,22,2,2,"sel 1"),B(a+"_off","message",x,335,28,22,2,1,"0")])
    lines.extend([L(a,0,a+"_sel"),L(a+"_sel",0,a+"_off"),L(a+"_off",0,b)])
for k,(n,label) in enumerate([("save","save preset"),("release","release all")]):
    boxes.append(B(n,"textbutton",640+k*130,275,110,22,1,3,text=label,**hint(n)))
boxes.append(B("rel_t","newobj",820,305,70,22,1,2,"t b b")); boxes.append(B("rel_0","message",820,335,28,22,2,1,"0"))
lines.extend([L("release",0,"rel_t"),L("rel_t",0,"rel_0")])
for n in ("freeze","infinite","hazefreeze","preset"): lines.append(L("rel_0",0,n))
boxes.extend([B("pr_msg","message",500,335,62,22,2,1,"$1 1000"),B("pr_line","newobj",500,365,50,22,3,2,"line 0.")])
lines.extend([L("preset",0,"pr_msg"),L("pr_msg",0,"pr_line"),L("pr_line",0,"morph")])

note("l_setup",20,405,90,"setup")
tab("mixmode",110,405,230,["dry/wet","send","wet send"],0)
tab("iomode",360,405,290,["mono/mono","mono/stereo","stereo"],2)
toggle("fxbypass",670,405,"bypass",0,90); toggle("trails",770,405,"trails",1,90)
for n,x in (("mixmode",110),("iomode",360),("fxbypass",670),("trails",790)):
    to_gen(n,x,435); lines.append(L(n,0,n+"_m"))

note("l_saved",20,480,600,"Saved preset (set by save preset, or edit here). The morph knob moves between the controls above and these.")
saved=[("morph","morph",0.0),("bpre","pre",0.4),("bwet","reverb",0.6),("bdecay","decay",0.85),("bdrift","drift",0.5),("btone","tone",0.2)]
for k,(n,label,init) in enumerate(saved):
    x=20+k*130
    dial(n,x,510,init,label); to_gen(n,x,565); lines.append(L(n,0,n+"_m"))
note("l_bchar",20,605,90,"character"); tab("bcharacter",110,605,260,CH,3)
note("l_bhaze",400,605,50,"haze"); tab("bhazesel",450,605,300,HZ,3)
to_gen("bcharacter",110,635); lines.append(L("bcharacter",0,"bcharacter_m"))
boxes.append(B("bhz_x","newobj",450,635,50,22,2,1,"* 0.25")); to_gen("bhaze",510,635)
lines.extend([L("bhazesel",0,"bhz_x"),L("bhz_x",0,"bhaze_m")])
# save: each current control is held in an object and banged into the preset
pairs=[("pre","bpre","float"),("wet","bwet","float"),("decay","bdecay","float"),("drift","bdrift","float"),("tone","btone","float"),
       ("character","bcharacter","int"),("hazesel","bhazesel","int")]
for k,(a,b,t) in enumerate(pairs):
    x=20+k*75
    boxes.append(B("st_"+a,"newobj",x,675,60,22,2,1,t))
    lines.extend([L(a,0,"st_"+a,1),L("save",0,"st_"+a,0),L("st_"+a,0,b)])

boxes.append(B("gen","newobj",20,720,130,22,2,2,"gen~ hazeverb",outlettype=["signal","signal"]))

y=42
note("g_head",960,y,460,"PARAMETERS",fontface=1,fontsize=13); y+=28
for n,name in [("ingain","input"),("pre","pre"),("wet","reverb"),("decay","decay"),("drift","drift"),("tone","tone"),("volume","volume"),
    ("character",None),("haze","haze"),("freeze",None),("infinite",None),("hazefreeze",None),("preset",None),("save",None),("release",None),
    ("mixmode",None),("iomode",None),("fxbypass",None),("trails",None),("morph","morph")]:
    text=(name+": " if name else "")+HELP[n]; k=1+len(text)//66
    note("g_"+n,960,y,460,text,linecount=k,fontsize=11); y+=18*k+7


import copy
def layout_full():
    P={"title":[16,6,220,30],"overview":[16,36,600,44]}
    P.update({"l_audio":[16,84,44,20],"adc":[64,80,30,30],"dac":[102,80,30,30],"l_file":[156,84,30,20],
              "open":[190,84,44,22],"loop":[238,84,52,22],"play":[294,83,24,24]})
    P["h_sound"]=[16,120,200,20]
    for k,n in enumerate(["ingain","pre","wet","decay","drift","tone","volume"]): P[n]=[20+k*86,142,56,48]
    P.update({"l_char":[16,202,64,20],"character":[90,200,300,24],"l_haze":[16,232,64,20],"hazesel":[90,230,360,24]})
    P["h_hold"]=[16,268,200,20]
    for k,n in enumerate(["freeze","infinite","hazefreeze"]): P[n]=[20+k*120,290,112,26]
    P["release"]=[400,290,110,26]
    P["h_preset"]=[16,328,300,20]
    P.update({"preset":[20,362,100,26],"save":[128,362,100,26],"morph":[250,350,56,48]})
    for k,n in enumerate(["bpre","bwet","bdecay","bdrift","btone"]): P[n]=[20+k*86,406,56,48]
    P.update({"l_bchar":[16,466,64,20],"bcharacter":[90,464,300,24],"l_bhaze":[16,496,64,20],"bhazesel":[90,494,360,24]})
    P["h_setup"]=[16,532,200,20]
    P.update({"mixmode":[20,554,230,24],"iomode":[262,554,290,24],"fxbypass":[20,586,100,24],"trails":[128,586,100,24]})
    P["g_head"]=[650,8,380,20]
    y=34
    for b in boxes:
        b=b["box"]
        if b["id"].startswith("g_") and b["id"]!="g_head":
            k=1+len(b["text"])//62
            P[b["id"]]=[650,y,390,15*k+4]; y+=15*k+10
    return P
def layout_device():   # a Max for Live device is only 169 px tall
    P={}
    for k,n in enumerate(["ingain","pre","wet","decay","drift","tone","volume"]): P[n]=[6+k*52,4,46,48]
    P.update({"character":[8,58,260,20],"hazesel":[8,84,300,20],"mixmode":[8,112,200,20],"iomode":[8,140,240,20],
              "fxbypass":[254,140,56,20],"trails":[314,140,56,20]})
    for k,n in enumerate(["freeze","infinite","hazefreeze","preset","save","release"]): P[n]=[384,6+k*26,88,20]
    for k,n in enumerate(["morph","bpre","bwet"]): P[n]=[486+k*60,4,46,48]
    for k,n in enumerate(["bdecay","bdrift","btone"]): P[n]=[486+k*60,58,46,48]
    P.update({"bcharacter":[486,114,240,20],"bhazesel":[486,140,280,20]})
    return P
HEADS={"h_sound":"SOUND","h_hold":"HOLD","h_preset":"SAVED PRESET (morph moves toward it)","h_setup":"SETUP",
       "l_audio":"audio","l_file":"file"}
def build(name,extra_b,extra_l,view):
    bx=copy.deepcopy(boxes+extra_b)
    for k,(i,t) in enumerate(HEADS.items()):
        if i in view: bx.append(B(i,"comment",960,1160+k*26,300,22,1,0,t,fontface=1))
    for b in bx:
        b=b["box"]
        if b["id"] in view: b["presentation"]=1; b["presentation_rect"]=view[b["id"]]
    missing=set(view)-{b["box"]["id"] for b in bx}
    assert not missing,missing
    pt=patcher("box",bx,lines+extra_l,1060 if "title" in view else 790,660 if "title" in view else 200)
    pt["patcher"]["openinpresentation"]=1
    json.dump(pt,open(f"{root}/{name}","w"),indent=1)

sig=["signal","signal"]
# standalone: live input or a file, and the pedal's MIDI map
eb=[B("adc","ezadc~",180,720,45,45,1,2,outlettype=sig),
    B("open","message",250,720,40,22,2,1,"open"),B("loop","message",300,720,48,22,2,1,"loop 1"),
    B("play","toggle",360,720,24,24,1,1),B("sf","newobj",250,750,75,22,2,3,"sfplay~ 2",outlettype=["signal","signal","bang"]),
    B("dac","ezdac~",20,760,45,45,2,0),B("l_io","comment",400,720,460,58,1,0,
    "Mic or line in: the left button. File: open, loop 1, then the toggle. Sound out: the speaker button. Use headphones with a mic.",linecount=3),
    B("l_midi","comment",20,820,860,40,1,0,"MIDI as on the pedal: CC 1 expression, 7 volume, 11 input level, 69 grain freeze, 70 character, 73 pre, 74 tone, 75 decay, 77 drift, 80 bypass, 91 reverb, 94 haze; program change.",linecount=2)]
el=[L("adc",0,"gen",0),L("adc",1,"gen",1),L("open",0,"sf"),L("loop",0,"sf"),L("play",0,"sf"),L("sf",0,"gen",0),L("sf",1,"gen",1),
    L("gen",0,"dac",0),L("gen",1,"dac",1)]
def cc(num,x,op,dest,outs=1):
    y0=870 if x<900 else 930
    x0=x if x<900 else x-900
    ins=6 if op.startswith("scale") else (9 if op.startswith("expr") else 2)
    if op.startswith("expr"): ins=1
    eb.extend([B(f"cc{num}","newobj",20+x0,y0,60,22,1,2,f"ctlin {num}"),B(f"cc{num}_op","newobj",20+x0,y0+28,110,22,ins,1,op)])
    el.extend([L(f"cc{num}",0,f"cc{num}_op"),L(f"cc{num}_op",0,dest)])
S="scale 0 127 0. 1."
for k,(num,dest) in enumerate([(1,"morph"),(7,"volume"),(73,"pre"),(75,"decay"),(77,"drift"),(91,"wet")]): cc(num,k*140,S,dest)
cc(74,900,"scale 0 126 0. 1.","tone"); cc(69,1040,"> 63","hazefreeze"); cc(70,1180,"/ 32","character"); cc(80,1320,"< 64","fxbypass")
cc(94,1460,"expr ($i1>25)+($i1>51)+($i1>76)+($i1>102)","hazesel")
eb.extend([B("cc11","newobj",1620-900+20,930,60,22,1,2,"ctlin 11"),B("cc11_op","newobj",740,958,110,22,6,1,S),
           B("pg","newobj",870,930,50,22,1,2,"pgmin"),B("pg_op","newobj",870,958,40,22,2,1,"> 1")])
to=[B("invol_m","newobj",740,986,100,22,1,1,"prepend invol")]; eb.extend(to)
el.extend([L("cc11",0,"cc11_op"),L("cc11_op",0,"invol_m"),L("invol_m",0,"gen"),L("pg",0,"pg_op"),L("pg_op",0,"preset")])
build("hazeverb.maxpat",eb,el,layout_full())
# Max for Live
build("hazeverb-m4l.maxpat",
      [B("pin","newobj",180,720,60,22,1,2,"plugin~",outlettype=sig),B("pout","newobj",20,760,60,22,2,2,"plugout~",outlettype=sig),
       B("l_m4l","comment",260,720,600,40,1,0,"Max for Live: paste into a blank Max Audio Effect, replacing its plugin~ and plugout~. MIDI-map the controls in Live.",linecount=2)],
      [L("pin",0,"gen",0),L("pin",1,"gen",1),L("gen",0,"pout",0),L("gen",1,"pout",1)],layout_device())

import sys
sys.path.insert(0, os.path.join(SRC, "..", "shared"))
import amxd
amxd.build(os.environ.get("PATCH_OUT", SRC), "hazeverb")
