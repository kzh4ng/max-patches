"""Behaviour of the DSP. Note plays from 1 s to 2 s unless stated."""
import math, re, unittest
from dsp import SOURCE, run

SILENT, AUDIBLE = -90, -50
CHARACTERS = ["sunset", "night", "desert", "ocean"]

class Sound(unittest.TestCase):
    def test_default_settings_make_sound(self):
        r = run()
        self.assertGreater(r.db(1.2, 2), -30)
        self.assertGreater(r.db(2.1, 2.6), AUDIBLE)

    def test_every_character_and_mix_mode_passes_audio(self):
        for c in range(4):
            for m in range(3):
                with self.subTest(character=CHARACTERS[c], mixmode=m):
                    r = run(character=c, mixmode=m, wet=1, decay=0.6)
                    self.assertGreater(r.db(1.2, 2), -35)
                    self.assertGreater(r.db(3, 4), AUDIBLE)

    def test_dry_wet_at_zero_is_dry(self):
        r = run(wet=0)
        self.assertGreater(r.db(1.2, 2), -30)
        self.assertLess(r.db(3, 4), SILENT)

    def test_send_at_zero_adds_no_reverb(self):
        self.assertLess(run(mixmode=1, wet=0).db(3, 4), SILENT)

    def test_full_haze_mutes_the_clean_signal_at_note_start(self):
        clean, grains = run(wet=0).db(1, 1.05), run(wet=0, haze=1).db(1, 1.05)
        self.assertLess(grains, clean - 15)

    def test_tone_fully_left_closes_the_direct_signal(self):
        self.assertLess(run(wet=0, tone=0).db(1.2, 2), SILENT)

    def test_decay_lengthens_the_tail(self):
        self.assertGreater(run(wet=1, decay=0.8).db(4, 5), run(wet=1, decay=0.3).db(4, 5) + 20)

    def test_freeze_keeps_new_notes_out_of_the_tail(self):
        self.assertLess(run(wet=1, freeze=1).db(3, 4), SILENT)

    def test_infinite_sustains_and_builds(self):
        a = run(20, wet=1, infinite=1)
        self.assertLess(abs(a.db(3, 4) - a.db(18, 19)), 3)
        b = run(20, notes=((1, 2), (9, 10)), wet=1, infinite=1)
        self.assertGreater(b.db(18, 19), a.db(18, 19) + 2)

    def test_bypass_trails(self):
        ev = [(2, "fxbypass", 1)]
        self.assertGreater(run(wet=0.7, trails=1, events=ev).db(2.5, 3), -30)
        self.assertLess(run(wet=0.7, trails=0, events=ev).db(2.5, 3), SILENT)

    def test_mono_out_has_identical_channels(self):
        r = run(iomode=0, wet=1)
        self.assertEqual(r.left, r.right)

    def test_mono_in_ignores_the_right_input(self):
        self.assertEqual(run(iomode=1, right=0, wet=1).left, run(iomode=1, right=1, wet=1).left)

    def test_morph_reaches_the_preset(self):
        self.assertGreater(run(morph=1, bdecay=0.9, bwet=1).db(4, 5), run(morph=0).db(4, 5) + 10)

    def test_extremes_stay_finite_and_in_range(self):
        for c in range(4):
            r = run(8, notes=((0, 6),), character=c, pre=1, decay=1, drift=1, tone=1, haze=1,
                    wet=1, ingain=1, infinite=1)
            self.assertTrue(all(math.isfinite(v) and -1 <= v <= 1 for v in r.left + r.right))

class Source(unittest.TestCase):
    """Things gen~ rejects that the C translation would silently accept."""
    src = re.sub(r"//.*", "", open(SOURCE).read())

    def test_variables_are_not_used_outside_their_block(self):
        main = self.src[self.src.index("Param pre("):]
        main = re.sub(r"^(Param|History|Delay|Data) .*;$", "", main, flags=re.M)
        stack, scopes, bad = [0], {}, set()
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
        # dsp.py has hand-written C versions of these; change both together
        helpers = self.src[:self.src.index("Param pre(")]
        self.assertEqual("".join(helpers.split()),
            "xfade(a,b,t){returna+(b-a)*t;}"
            "soft(y){a=abs(y);z=y;if(a>0.7){z=sign(y)*(0.7+0.3*tanh((a-0.7)/0.3));}returnz;}"
            "world(sel,va,vb,vc,vd){v=xfade(va,vb,clamp(sel,0,1));v=xfade(v,vc,clamp(sel-1,0,1));"
            "returnxfade(v,vd,clamp(sel-2,0,1));}")
