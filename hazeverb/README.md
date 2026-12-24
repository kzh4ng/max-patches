# hazeverb

Stereo ambient reverb with a granular layer. Its controls are modelled on the
feature description of a hardware ambient pedal; the algorithm is our own.

Keep the three files together. Open `hazeverb.maxpat` in Max, or for Ableton
paste `hazeverb-m4l.maxpat` into a blank Max Audio Effect and save the device
next to `hazeverb.gendsp`.

| Control | Effect |
|---|---|
| pre | 0 to 250 ms before the reverb |
| decay | about 0.4 to 40 s |
| drift | tape-like pitch wobble |
| tone | left: tail darkens as it fades; right: low cut |
| haze | from a few grains to grains only, as the reverb input |
| wet | dry/wet |
| amber, ink, sand, tide | damping, drift speed, grain length and pitch |
| freeze tail / freeze grains | hold the reverb / hold the grain memory |

`hazeverb.genexpr` is a readable copy of the code inside `hazeverb.gendsp`.
