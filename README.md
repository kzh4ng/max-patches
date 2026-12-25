# max-patches

Max/MSP and Max for Live patches.

## theremin

A two-hand webcam theremin. Open `theremin/theremin.maxpat` in Max 8 or later
(keep the folder together), allow camera access, then click the speaker.

| Control | Sound |
|---|---|
| Right hand height | Pitch (C3 to C6, continuous) |
| Right hand openness | Filter brightness |
| Left hand openness | Volume (fist or no hand = silent) |
| Left hand height | Delay amount |

Hold a fist and click `calibrate fist`, then an open hand and click `calibrate open`.

Needs an internet connection: the MediaPipe library and model load from the web.

Test the hand math with `node theremin/test.js`.

Approach based on lysdexic-audio/jweb-hands-gesture-recognizer (MediaPipe in `jweb`).

## hazeverb

Ambient reverb with a granular layer. See `hazeverb/README.md`.

## undertow

Random-drift vibrato and chorus with a low-pass gate. See `undertow/README.md`.

## Tests

    python3 -m unittest discover -s hazeverb/tests
    python3 -m unittest discover -s undertow/tests

Need Python 3 and gcc. Common test code is in `shared/`.
