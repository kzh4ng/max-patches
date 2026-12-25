# hazeverb

Stereo ambient reverb with a granular layer, modelled on the manual of a
hardware ambient pedal. The algorithm is our own.

Keep the files together. Open `hazeverb.maxpat` in Max, or for Ableton paste
`hazeverb-m4l.maxpat` into a blank Max Audio Effect and save the device next to
`hazeverb.gendsp`. Each control is described in the patch window.

Signal path: input, haze, drift, tone (the direct signal), then pre-delay and
reverb. Mix modes: dry/wet, send, wet send.

Holds: freeze, infinite, grain freeze, preset (1 s morph). `save preset` stores
pre, reverb, decay, drift, tone, haze and character.

MIDI (standalone patch): CC 1 expression, 7 volume, 11 input level, 69 grain
freeze, 70 character, 73 pre, 74 tone, 75 decay, 77 drift, 80 bypass, 91 reverb,
94 haze. Program change 0 returns to the current sound, others go to the preset.

Not included: momentary holds, CC 64/79 (hold and assign), stored heel/toe
expression mapping (CC 1 sweeps current to preset), true relay bypass.

`hazeverb.genexpr` is a readable copy of the code inside `hazeverb.gendsp`.

## Tests

    python3 -m unittest discover -s tests     # from this folder; needs Python 3 and gcc
    python3 tools/build_patches.py            # after editing the DSP or the layout

The tests use `../shared`, so keep the repo folders together. The sound tests run a C translation of `hazeverb.genexpr`, and the layout tests read
the patch files. Neither runs Max, so open the patch once after a change.
If you change the layout in Max, copy it into `tools/build_patches.py`, or the next
rebuild will overwrite it.
