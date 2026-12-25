# undertow

A vibrato and chorus whose pitch drifts at random, followed by a low-pass filter that
opens as you play. Modeled on the block diagram and control descriptions in the
Fairfield Circuitry Shallow Water manual. Unofficial, and not a circuit model.

- **Max:** open `undertow.maxpat` (keep `undertow.gendsp` beside it).
- **Ableton:** paste the contents of `undertow-m4l.maxpat` into a blank Max Audio
  Effect in place of its `plugin~` and `plugout~`, turn on Open in Presentation in the
  Patcher Inspector, and save with `undertow.gendsp` in the same folder.

## From the manual

Signal path, the six knobs, boost and pad (6 dB each), LPG adjust, true bypass, unity
volume around noon, and a delay of a few dozen milliseconds.

The delay is modeled as a fixed number of stages with a moving clock, so a sudden clock
change bends the pitch for one delay length and then settles, as it would in hardware.

## My estimates

The manual gives no numbers for these: 28 ms centre delay, steps 4 s to 40 ms apart,
damp 3 ms to 3 s, up to 0.35 octave of clock movement, 6.5 kHz anti-alias filter,
filter range and envelope times, hiss level.

## Differences

- `pad` is on by default because Ableton is line level. The pedal ships with it off.
- `hiss`, `stereo` and `wide` are extras. `mono` is the pedal.
- The pad's change in input impedance has no equivalent here.

## Rebuild and test

    python3 tools/build_patches.py
    python3 -m unittest discover -s tests
