# hazeverb

Stereo ambient reverb with a granular layer. Its controls are modelled on the
feature description of a hardware ambient pedal; the algorithm is our own.

Keep the three files together. Open `hazeverb.maxpat` in Max, or for Ableton
paste `hazeverb-m4l.maxpat` into a blank Max Audio Effect and save the device
next to `hazeverb.gendsp`.

| Control | Effect |
|---|---|
| pre | gap between the attack and the reverb, 0 to 250 ms |
| decay | about 0.4 to 40 s |
| drift | tape-like wow and flutter |
| tone | left: low-pass gate, fading notes get quieter and darker; right: low cut |
| haze | a few grains, up to grains only |
| wet | dry/wet |
| freeze tail | holds the reverb and takes no new input |
| infinite decay | the tail never fades and new notes stack on it |
| freeze grains | holds the grain memory |
| morph | blends preset A (top row) into preset B; CC 11 in the standalone patch |
| mono input | feeds both sides from the left input |

| Character | Feel |
|---|---|
| sunset | soft, glowing tails |
| night | deep, overlapping, half-speed grains |
| desert | immediate attacks, short grains |
| ocean | broad and fluid |

`hazeverb.genexpr` is a readable copy of the code inside `hazeverb.gendsp`.
