{
 "patcher": {
  "fileversion": 1,
  "appversion": {
   "major": 8,
   "minor": 5,
   "revision": 0,
   "architecture": "x64",
   "modernui": 1
  },
  "classnamespace": "box",
  "rect": [
   60,
   90,
   1260,
   840
  ],
  "boxes": [
   {
    "box": {
     "id": "title",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      10,
      900,
      22
     ],
     "text": "Webcam theremin. Right hand: height = pitch, openness = brightness. Left hand: openness = volume, height = delay. Click the speaker to start audio."
    }
   },
   {
    "box": {
     "id": "lb",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      20,
      40,
      70,
      22
     ],
     "text": "loadbang",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "read",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      20,
      70,
      168,
      22
     ],
     "text": "readfile theremin.html",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "reload",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      190,
      70,
      56,
      22
     ],
     "text": "reload",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "cf",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      260,
      70,
      112,
      22
     ],
     "text": "calibrate fist",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "co",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      370,
      70,
      112,
      22
     ],
     "text": "calibrate open",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "calhelp",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      480,
      70,
      180,
      22
     ],
     "text": "<- hold the pose, then click"
    }
   },
   {
    "box": {
     "id": "web",
     "maxclass": "jweb",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      20,
      100,
      480,
      390
     ],
     "outlettype": [
      ""
     ],
     "rendermode": 0
    }
   },
   {
    "box": {
     "id": "route",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      520,
      100,
      140,
      22
     ],
     "text": "route hands status",
     "outlettype": [
      "",
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "pst",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      660,
      135,
      112,
      22
     ],
     "text": "print theremin",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "un",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 6,
     "patching_rect": [
      520,
      135,
      300,
      22
     ],
     "text": "unpack i f f i f f",
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "v0",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      520,
      185,
      60,
      22
     ],
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "n0",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      520,
      165,
      75,
      22
     ],
     "text": "R present"
    }
   },
   {
    "box": {
     "id": "v1",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      600,
      185,
      60,
      22
     ],
     "outlettype": [
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "n1",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      600,
      165,
      75,
      22
     ],
     "text": "pitch"
    }
   },
   {
    "box": {
     "id": "v2",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      680,
      185,
      60,
      22
     ],
     "outlettype": [
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "n2",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      680,
      165,
      75,
      22
     ],
     "text": "brightness"
    }
   },
   {
    "box": {
     "id": "v3",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      760,
      185,
      60,
      22
     ],
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "n3",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      760,
      165,
      75,
      22
     ],
     "text": "L present"
    }
   },
   {
    "box": {
     "id": "v4",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      840,
      185,
      60,
      22
     ],
     "outlettype": [
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "n4",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      840,
      165,
      75,
      22
     ],
     "text": "delay"
    }
   },
   {
    "box": {
     "id": "v5",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      920,
      185,
      60,
      22
     ],
     "outlettype": [
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "n5",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      920,
      165,
      75,
      22
     ],
     "text": "volume"
    }
   },
   {
    "box": {
     "id": "gate",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      600,
      225,
      42,
      22
     ],
     "text": "gate",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "midi",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      600,
      260,
      154,
      22
     ],
     "text": "expr 48. + $f1 * 36.",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "mtof",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      600,
      290,
      42,
      22
     ],
     "text": "mtof",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "fp",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      600,
      320,
      77,
      22
     ],
     "text": "pack f 40",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "fl",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "patching_rect": [
      600,
      350,
      49,
      22
     ],
     "text": "line~",
     "outlettype": [
      "signal",
      "bang"
     ]
    }
   },
   {
    "box": {
     "id": "cut",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      720,
      260,
      196,
      22
     ],
     "text": "expr 200. * pow(40.\\, $f1)",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "cp",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      720,
      320,
      77,
      22
     ],
     "text": "pack f 40",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "cl",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "patching_rect": [
      720,
      350,
      49,
      22
     ],
     "text": "line~",
     "outlettype": [
      "signal",
      "bang"
     ]
    }
   },
   {
    "box": {
     "id": "dly",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      900,
      260,
      49,
      22
     ],
     "text": "* 0.6",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "dp",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      900,
      320,
      77,
      22
     ],
     "text": "pack f 80",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "dl",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "patching_rect": [
      900,
      350,
      49,
      22
     ],
     "text": "line~",
     "outlettype": [
      "signal",
      "bang"
     ]
    }
   },
   {
    "box": {
     "id": "vol",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      1010,
      260,
      112,
      22
     ],
     "text": "expr $f1 * $f1",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "ap",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      1010,
      320,
      77,
      22
     ],
     "text": "pack f 60",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "al",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "patching_rect": [
      1010,
      350,
      49,
      22
     ],
     "text": "line~",
     "outlettype": [
      "signal",
      "bang"
     ]
    }
   },
   {
    "box": {
     "id": "wd",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      1120,
      225,
      77,
      22
     ],
     "text": "delay 300",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "zero",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      1120,
      260,
      40,
      22
     ],
     "text": "0.",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "saw",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      600,
      400,
      42,
      22
     ],
     "text": "saw~",
     "outlettype": [
      "signal"
     ]
    }
   },
   {
    "box": {
     "id": "sin",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      680,
      400,
      56,
      22
     ],
     "text": "cycle~",
     "outlettype": [
      "signal"
     ]
    }
   },
   {
    "box": {
     "id": "lp",
     "maxclass": "newobj",
     "numinlets": 3,
     "numoutlets": 1,
     "patching_rect": [
      600,
      440,
      119,
      22
     ],
     "text": "lores~ 1000 0.3",
     "outlettype": [
      "signal"
     ]
    }
   },
   {
    "box": {
     "id": "sinamp",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      720,
      440,
      56,
      22
     ],
     "text": "*~ 0.5",
     "outlettype": [
      "signal"
     ]
    }
   },
   {
    "box": {
     "id": "mix",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      600,
      480,
      40,
      22
     ],
     "text": "+~",
     "outlettype": [
      "signal"
     ]
    }
   },
   {
    "box": {
     "id": "amp",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      600,
      520,
      40,
      22
     ],
     "text": "*~",
     "outlettype": [
      "signal"
     ]
    }
   },
   {
    "box": {
     "id": "send",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      760,
      520,
      40,
      22
     ],
     "text": "*~",
     "outlettype": [
      "signal"
     ]
    }
   },
   {
    "box": {
     "id": "tin",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      760,
      550,
      40,
      22
     ],
     "text": "+~",
     "outlettype": [
      "signal"
     ]
    }
   },
   {
    "box": {
     "id": "tapin",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      760,
      580,
      91,
      22
     ],
     "text": "tapin~ 1000",
     "outlettype": [
      "tapconnect"
     ]
    }
   },
   {
    "box": {
     "id": "tap",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      760,
      610,
      91,
      22
     ],
     "text": "tapout~ 375",
     "outlettype": [
      "signal"
     ]
    }
   },
   {
    "box": {
     "id": "fb",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      880,
      610,
      56,
      22
     ],
     "text": "*~ 0.4",
     "outlettype": [
      "signal"
     ]
    }
   },
   {
    "box": {
     "id": "sum",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      600,
      650,
      40,
      22
     ],
     "text": "+~",
     "outlettype": [
      "signal"
     ]
    }
   },
   {
    "box": {
     "id": "trim",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      600,
      680,
      63,
      22
     ],
     "text": "*~ 0.25",
     "outlettype": [
      "signal"
     ]
    }
   },
   {
    "box": {
     "id": "clip",
     "maxclass": "newobj",
     "numinlets": 3,
     "numoutlets": 1,
     "patching_rect": [
      600,
      710,
      112,
      22
     ],
     "text": "clip~ -0.8 0.8",
     "outlettype": [
      "signal"
     ]
    }
   },
   {
    "box": {
     "id": "dac",
     "maxclass": "ezdac~",
     "numinlets": 2,
     "numoutlets": 0,
     "patching_rect": [
      600,
      750,
      45,
      45
     ]
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "source": [
      "lb",
      0
     ],
     "destination": [
      "read",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "read",
      0
     ],
     "destination": [
      "web",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "reload",
      0
     ],
     "destination": [
      "web",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "cf",
      0
     ],
     "destination": [
      "web",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "co",
      0
     ],
     "destination": [
      "web",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "web",
      0
     ],
     "destination": [
      "route",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "route",
      1
     ],
     "destination": [
      "pst",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "route",
      0
     ],
     "destination": [
      "un",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "un",
      0
     ],
     "destination": [
      "v0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "un",
      1
     ],
     "destination": [
      "v1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "un",
      2
     ],
     "destination": [
      "v2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "un",
      3
     ],
     "destination": [
      "v3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "un",
      4
     ],
     "destination": [
      "v4",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "un",
      5
     ],
     "destination": [
      "v5",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "v0",
      0
     ],
     "destination": [
      "gate",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "v1",
      0
     ],
     "destination": [
      "gate",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "gate",
      0
     ],
     "destination": [
      "midi",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "midi",
      0
     ],
     "destination": [
      "mtof",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fp",
      0
     ],
     "destination": [
      "fl",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "mtof",
      0
     ],
     "destination": [
      "fp",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "cp",
      0
     ],
     "destination": [
      "cl",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "v2",
      0
     ],
     "destination": [
      "cut",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "cut",
      0
     ],
     "destination": [
      "cp",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "dp",
      0
     ],
     "destination": [
      "dl",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "v4",
      0
     ],
     "destination": [
      "dly",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "dly",
      0
     ],
     "destination": [
      "dp",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ap",
      0
     ],
     "destination": [
      "al",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "v5",
      0
     ],
     "destination": [
      "vol",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "vol",
      0
     ],
     "destination": [
      "ap",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "route",
      0
     ],
     "destination": [
      "wd",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wd",
      0
     ],
     "destination": [
      "zero",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "zero",
      0
     ],
     "destination": [
      "ap",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fl",
      0
     ],
     "destination": [
      "saw",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fl",
      0
     ],
     "destination": [
      "sin",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "saw",
      0
     ],
     "destination": [
      "lp",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "cl",
      0
     ],
     "destination": [
      "lp",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "sin",
      0
     ],
     "destination": [
      "sinamp",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "lp",
      0
     ],
     "destination": [
      "mix",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "sinamp",
      0
     ],
     "destination": [
      "mix",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "mix",
      0
     ],
     "destination": [
      "amp",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "al",
      0
     ],
     "destination": [
      "amp",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "amp",
      0
     ],
     "destination": [
      "send",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "dl",
      0
     ],
     "destination": [
      "send",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "send",
      0
     ],
     "destination": [
      "tin",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tin",
      0
     ],
     "destination": [
      "tapin",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tapin",
      0
     ],
     "destination": [
      "tap",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tap",
      0
     ],
     "destination": [
      "fb",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fb",
      0
     ],
     "destination": [
      "tin",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "amp",
      0
     ],
     "destination": [
      "sum",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tap",
      0
     ],
     "destination": [
      "sum",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "sum",
      0
     ],
     "destination": [
      "trim",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "trim",
      0
     ],
     "destination": [
      "clip",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "clip",
      0
     ],
     "destination": [
      "dac",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "clip",
      0
     ],
     "destination": [
      "dac",
      1
     ]
    }
   }
  ]
 }
}