"""Translates a patch's .genexpr to C so it can be run and measured without Max."""
import array, atexit, math, os, re, shutil, subprocess, tempfile

def translate(source):
    with open(source) as f:
        src = f.read()
    src = re.sub(r"//.*", "", src)
    src = re.sub(r"^world\(.*?^\}\n", "", src, flags=re.M|re.S)
    src = re.sub(r"^soft\(.*?^\}\n", "", src, flags=re.M|re.S)
    src = re.sub(r"^xfade\(.*$", "", src, flags=re.M)
    params = re.findall(r"Param (\w+)\(([\d.]+)", src)
    delays = [n for l in re.findall(r"^Delay (.*);", src, re.M) for n in re.findall(r"(\w+)\(", l)]
    datas = [(n,s) for l in re.findall(r"^Data (.*);", src, re.M) for n,s in re.findall(r"(\w+)\((\d+)\)", l)]
    hist = [(n,v) for l in re.findall(r"^History (.*);", src, re.M) for n,v in re.findall(r"(\w+)\(([\d.]+)\)", l)]
    body = re.sub(r"^(Param|Delay|Data|History) .*;\n", "", src, flags=re.M)
    body = re.sub(r"(\w+)\.read\(([^;]*?)(, interp=\"linear\")?\);", r"dread(&\1, \2);", body)
    body = re.sub(r"(\w+)\.write\((.*)\);", r"dwrite(&\1, \2);", body)
    body = body.replace(', interp="linear")', ")")
    names = {p for p,_ in params}|{h for h,_ in hist}|set(delays)|{d for d,_ in datas}
    local = sorted(set(re.findall(r"(?:^|[;{(])\s*([a-z]\w*)\s*\+?=(?!=)", body, re.M)) - names - {"out1","out2"})
    body = re.sub(r"(\w+|\([^()]*\)) % (\w+|1)", r"fmod(\1, \2)", body)
    c = r'''#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#define samplerate 48000.0
#define twopi 6.283185307179586
#define halfpi 1.5707963267948966
typedef struct { double b[48000]; int w; } Dl;
static double dread(Dl*d,double t){ if(t<1)t=1; double p=d->w-t; while(p<0)p+=48000; int i=(int)p; double f=p-i; return d->b[i]*(1-f)+d->b[(i+1)%48000]*f; }
static void dwrite(Dl*d,double x){ d->b[d->w]=x; d->w=(d->w+1)%48000; }
static double noise(void){ return rand()/(double)RAND_MAX*2-1; }
static double peek(double*b,double i){ int k=(int)i; double f=i-k; return f? b[k]*(1-f)+b[k+1]*f : b[k]; }
static void poke(double*b,double v,double i){ b[(int)i]=v; }
static double clamp(double x,double a,double b_){ return x<a?a:x>b_?b_:x; }
static double fixdenorm(double x){ return fabs(x)<1e-18?0:x; }
static double xfade(double a,double b,double t){ return a+(b-a)*t; }
static double soft(double y){ double a=fabs(y); return a>0.7 ? (y>0?1:-1)*(0.7+0.3*tanh((a-0.7)/0.3)) : y; }
static double world(double c,double s,double n,double d,double o){ double v=xfade(s,n,clamp(c,0,1)); v=xfade(v,d,clamp(c-1,0,1)); return xfade(v,o,clamp(c-2,0,1)); }
static double wrap(double x,double a,double b_){ double r=fmod(x-a,b_-a); return (r<0?r+b_-a:r)+a; }
#define min(a,b) fmin(a,b)
#define max(a,b) fmax(a,b)
#define abs(a) fabs(a)
'''
    c += "".join(f"static double {p}={v};\n" for p,v in params)
    c += "".join(f"static double {h}={v};\n" for h,v in hist)
    c += "".join(f"static Dl {d};\n" for d in delays)
    c += "".join(f"static double {d}[{s}+1];\n" for d,s in datas)
    c += "static void tick(double in1,double in2,double*o1,double*o2){ double out1,out2,i; double " + ",".join(x for x in local if x!="i") + ";\n" + body + "\n*o1=out1;*o2=out2;}\n"

    c += "int main(int n,char**v){ double secs=atof(v[1]),rg=atof(v[2]),L_,R_; srand(1);\n"
    c += " for(long s=0;s<(long)(48000*secs);s++){ double t=s/48000.0, in=0;\n"
    c += "  for(int a=3;a<n;a++){ char k[32]; double x,y,amp=0.4,hz=220;\n"
    c += "   if(sscanf(v[a],\"note:%lf:%lf:%lf:%lf\",&x,&y,&amp,&hz)>=2){ if(t>=x&&t<y) in+=amp*sin(twopi*hz*t); continue; }\n"
    c += "   if(sscanf(v[a],\"%lf:%31[^=]=%lf\",&x,k,&y)!=3 || s!=(long)(48000*x)) continue;\n"
    for p,_ in params: c += f"   if(!strcmp(k,\"{p}\")) {p}=y;\n"
    c += "  }\n  tick(in,in*rg,&L_,&R_);\n"
    c += "  fwrite(&L_,8,1,stdout); fwrite(&R_,8,1,stdout); }\n return 0; }\n"
    return c, {p: float(v) for p,v in params}

class Result:
    def __init__(self, raw):
        a = array.array("d", raw); self.left, self.right = a[0::2], a[1::2]
    def db(self, start, end):
        x = self.left[int(48000*start):int(48000*end)]
        return 10*math.log10(sum(v*v for v in x)/len(x) + 1e-20)

class Simulator:
    def __init__(self, source):
        self.source, self.dir = source, None
    def _binary(self):
        if self.dir is None:
            d = tempfile.mkdtemp(); atexit.register(shutil.rmtree, d, True)
            code, self.params = translate(self.source)
            with open(os.path.join(d, "h.c"), "w") as f:
                f.write(code)
            subprocess.run(["gcc", "-O2", "-o", "h", "h.c", "-lm"], cwd=d, check=True)
            self.dir = d
        return os.path.join(self.dir, "h")
    def run(self, secs=5, notes=((1, 2),), right=1.0, events=(), **params):
        """Play sine notes: (start, end[, level, Hz]), default 0.4 at 220 Hz.
        events = [(time, name, value)]. The first second is silent by default
        so parameter smoothing can settle."""
        exe = self._binary()
        events = [(0, k, v) for k, v in params.items()] + list(events)
        unknown = {k for _, k, _ in events} - set(self.params)
        assert not unknown, f"not parameters of the DSP: {unknown}"
        args = [exe, str(secs), str(right)] + ["note:" + ":".join(map(str, n)) for n in notes]
        args += [f"{t}:{k}={v}" for t, k, v in events]
        return Result(subprocess.run(args, check=True, capture_output=True).stdout)
