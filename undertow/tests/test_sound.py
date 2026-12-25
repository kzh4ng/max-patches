"""Behaviour of the DSP, taken from the claims in the pedal's manual."""
import cmath, json, math, os, unittest
from dsp import HERE, SOURCE, run
from gensim import translate
from sourcechecks import SourceChecks

SR = 48000
def cents(x, start, end, hz):
    """Pitch deviation in cents every 2 ms, from the phase of the fundamental.
    Good for bends up to about 25% at 1 kHz, more than the patch can make."""
    hop, taps = SR // 500, 5
    sums = []
    for a in range(int(start*SR), int(end*SR) - hop, hop):
        re = im = 0.0
        for i in range(a, a + hop):
            w = 2*math.pi*hz*i/SR
            re += x[i]*math.cos(w); im -= x[i]*math.sin(w)
        sums.append(complex(re, im))
    phase = [cmath.phase(sum(sums[i:i+taps])) for i in range(len(sums) - taps)]
    turns = [((q - p + math.pi) % (2*math.pi) - math.pi)/(2*math.pi) for p, q in zip(phase, phase[1:])]
    return [1200*math.log2(1 + t*SR/(hop*hz)) for t in turns]
def wobble(secs=9, **p):
    base = dict(p_mix=1, p_lpg=1, hiss=0)
    r = run(secs, notes=((0, secs, 0.4, 1000),), **{**base, **p})
    c = cents(r.left, 1, secs, 1000)
    return math.sqrt(sum(v*v for v in c)/len(c)), c

class Sound(unittest.TestCase):
    def test_default_settings_make_sound_near_unity(self):
        self.assertLess(abs(run().db(1.2, 2) - 20*math.log10(0.4/math.sqrt(2))), 3)

    def test_volume_is_unity_at_noon_and_louder_above(self):
        noon = run(p_mix=0, notes=((1, 2, 0.1),))
        self.assertAlmostEqual(noon.db(1.2, 2), 20*math.log10(0.1/math.sqrt(2)), delta=0.2)
        self.assertAlmostEqual(run(p_mix=0, volume=1, notes=((1, 2, 0.1),)).db(1.2, 2) - noon.db(1.2, 2), 12, delta=0.3)

    def test_boost_and_pad_are_6_db_each(self):
        lv = lambda b, p: run(p_mix=0, boost=b, pad=p, notes=((1, 2, 0.1),)).db(1.2, 2)
        self.assertAlmostEqual(lv(1, 0) - lv(1, 1), 6, delta=0.2)
        self.assertAlmostEqual(lv(1, 1) - lv(0, 1), 6, delta=0.2)

    def test_depth_zero_is_steady_and_more_depth_moves_more(self):
        off, low, high = (wobble(p_depth=d, p_damp=0.3)[0] for d in (0, 0.4, 1))
        self.assertLess(off, 0.5)
        self.assertGreater(low, 1)
        self.assertGreater(high, 3*low)

    def test_default_wobble_is_audible_but_subtle(self):
        rms, c = wobble()
        self.assertGreater(rms, 3)
        self.assertLess(max(map(abs, c)), 100)

    def test_damp_softens_the_pitch_movement(self):
        self.assertGreater(wobble(p_damp=0.3)[0], 5*wobble(p_damp=0.9)[0])

    def test_high_rate_and_damp_cancel_out(self):
        self.assertLess(wobble(p_rate=1, p_damp=0.8, p_depth=1)[0], 0.3*wobble(p_rate=0.5, p_damp=0.4, p_depth=1)[0])

    def test_rate_goes_from_rare_to_nervous(self):
        busy = lambda r: sum(abs(v) > 5 for v in wobble(12, p_rate=r, p_damp=0, p_depth=0.8)[1])
        self.assertGreater(busy(0.8), 4*max(1, busy(0)))

    def test_pitch_does_not_wander_off_centre(self):
        # a delay that slowly ran away would show up as a constant offset
        c = wobble(20, p_depth=1, p_damp=0.5)[1]
        self.assertLess(abs(sum(c)/len(c)), 3)

    def test_slow_movement_is_heard_as_chorus_with_dry_mixed_in(self):
        def swing(mix):
            r = run(20, notes=((0, 20, 0.2, 1000),), p_mix=mix, p_damp=0.85, p_depth=0.9, p_lpg=1, hiss=0)
            d = [r.db(t/4, t/4 + 0.25) for t in range(8, 78)]
            return max(d) - min(d)
        self.assertLess(swing(1), 1)
        self.assertGreater(swing(0.5), 3)

    def test_low_lpg_is_darker_and_chokes_quiet_notes(self):
        lv = lambda amp, lpg: run(3, notes=((1, 2.5, amp, 2000),), p_lpg=lpg, p_depth=0, hiss=0).db(1.5, 2.4) - 20*math.log10(amp)
        self.assertGreater(lv(0.4, 1), lv(0.4, 0.2) + 6)
        self.assertGreater(lv(0.4, 0.5), lv(0.03, 0.5) + 10)

    def test_lpg_adjust_raises_the_resting_filter(self):
        lv = lambda a: run(3, p_lpg=0, lpgadj=a, p_depth=0, hiss=0).db(1.5, 2)
        self.assertGreater(lv(1), lv(0) + 10)

    def test_filter_closes_on_the_hiss_when_you_stop(self):
        r = lambda **p: run(4, p_depth=0, hiss=1, **p).db(3, 4)
        self.assertLess(r(), -65)
        self.assertLess(run(4, hiss=0).db(3.5, 4), -90)

    def test_routing(self):
        m = run(iomode=0); self.assertEqual(m.left, m.right)
        gap = lambda r: max(abs(a - b) for a, b in zip(r.left[SR:], r.right[SR:]))   # once settled
        self.assertLess(gap(run(iomode=1, hiss=0)), 1e-6)
        self.assertGreater(gap(run(iomode=2, hiss=0)), 0.01)
        one_side = run(iomode=1, right=0, hiss=0)
        self.assertLess(max(map(abs, one_side.right[SR:])), 1e-6)

    def test_bypass_is_the_untouched_input(self):
        r = run(3, fxbypass=1, notes=((1, 2, 0.4),))
        err = max(abs(r.left[i] - 0.4*math.sin(2*math.pi*220*i/SR)) for i in range(int(1.1*SR), int(1.9*SR)))
        self.assertLess(err, 1e-4)

    def test_extremes_stay_finite_and_in_range(self):
        for damp in (0, 1):
            for lpg in (0, 1):
                r = run(8, notes=((0, 6, 1),), p_rate=1, p_damp=damp, p_depth=1, p_lpg=lpg, lpgadj=lpg,
                        volume=1, boost=1, pad=0, hiss=1, iomode=2)
                self.assertTrue(all(math.isfinite(v) and -1 <= v <= 1 for v in r.left + r.right))

    def test_controls_load_with_the_dsp_defaults(self):
        params = translate(SOURCE)[1]
        for f in ("undertow.maxpat", "undertow-m4l.maxpat"):
            with open(os.path.join(HERE, "..", f)) as h:
                boxes = [b["box"] for b in json.load(h)["patcher"]["boxes"]]
            shown = {b["varname"]: b["saved_attribute_attributes"]["valueof"]["parameter_initial"][0] for b in boxes if b.get("varname")}
            self.assertEqual(shown, params)

class Source(SourceChecks, unittest.TestCase):
    source = SOURCE
