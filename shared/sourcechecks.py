import re

class SourceChecks:
    """Things gen~ rejects that the C translation would silently accept."""
    source = None
    @property
    def src(self):
        with open(self.source) as f:
            return re.sub(r"//.*", "", f.read())

    def test_variables_are_not_used_outside_their_block(self):
        main = self.src[self.src.index("Param "):]
        main = re.sub(r"^(Param|History|Delay|Data) .*;$", "", main, flags=re.M)
        stack, bad = [0], set()
        # History values belong to the whole program, wherever they are assigned
        scopes = {n: 0 for l in re.findall(r"^History (.*);", self.src, re.M) for n in re.findall(r"(\w+)\(", l)}
        for t in re.finditer(r"\{|\}|(?<![.\w\"])([A-Za-z_]\w*)(\s*(?:\+?=(?!=)))?", main):
            if t[0] == "{": stack.append(t.start())
            elif t[0] == "}": stack.pop()
            elif t[1] in scopes:
                if scopes[t[1]] not in stack: bad.add(t[1])
            elif t[2]: scopes[t[1]] = stack[-1]
        self.assertEqual(bad - {"interp"}, set(), "declare these before the braces")

    def test_no_risky_variable_names(self):
        risky = "r s rate size pitch t60 mix gate send pi e accum".split()
        found = [n for n in risky if re.search(rf"(?<![.\w]){n}\s*=(?!=)", self.src)]
        self.assertEqual(found, [])

    def test_helper_functions_match_the_c_copies(self):
        # gensim.py has hand-written C versions of these; change both together
        known = {
            "xfade": "xfade(a,b,t){returna+(b-a)*t;}",
            "soft": "soft(y){a=abs(y);z=y;if(a>0.7){z=sign(y)*(0.7+0.3*tanh((a-0.7)/0.3));}returnz;}",
            "world": "world(sel,va,vb,vc,vd){v=xfade(va,vb,clamp(sel,0,1));v=xfade(v,vc,clamp(sel-1,0,1));"
                     "returnxfade(v,vd,clamp(sel-2,0,1));}"}
        helpers = "".join(self.src[:self.src.index("Param ")].split())
        for text in known.values():
            helpers = helpers.replace(text, "")
        self.assertEqual(helpers, "")
