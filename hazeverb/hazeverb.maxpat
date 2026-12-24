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
   1360,
   760
  ],
  "boxes": [
   {
    "box": {
     "id": "title",
     "maxclass": "comment",
     "patching_rect": [
      20,
      10,
      800,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "Hazeverb. Use headphones with the mic. Click the speaker to start; play a file with open, then the toggle."
    }
   },
   {
    "box": {
     "id": "gen",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      330,
      130,
      22
     ],
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "signal",
      "signal"
     ],
     "text": "gen~ hazeverb"
    }
   },
   {
    "box": {
     "id": "pre",
     "maxclass": "live.dial",
     "patching_rect": [
      20,
      140,
      50,
      48
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "pre",
       "parameter_shortname": "pre",
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_mmin": 0.0,
       "parameter_mmax": 1.0,
       "parameter_unitstyle": 1,
       "parameter_initial": [
        0.2
       ]
      }
     },
     "parameter_enable": 1,
     "varname": "pre",
     "annotation_name": "pre",
     "annotation": "Gap between your note and the reverb, 0 to 250 ms."
    }
   },
   {
    "box": {
     "id": "prem",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      220,
      68,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "prepend pre"
    }
   },
   {
    "box": {
     "id": "decay",
     "maxclass": "live.dial",
     "patching_rect": [
      90,
      140,
      50,
      48
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "decay",
       "parameter_shortname": "decay",
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_mmin": 0.0,
       "parameter_mmax": 1.0,
       "parameter_unitstyle": 1,
       "parameter_initial": [
        0.6
       ]
      }
     },
     "parameter_enable": 1,
     "varname": "decay",
     "annotation_name": "decay",
     "annotation": "How long the reverb lasts, about 0.4 to 40 s."
    }
   },
   {
    "box": {
     "id": "decaym",
     "maxclass": "newobj",
     "patching_rect": [
      90,
      220,
      68,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "prepend decay"
    }
   },
   {
    "box": {
     "id": "drift",
     "maxclass": "live.dial",
     "patching_rect": [
      160,
      140,
      50,
      48
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "drift",
       "parameter_shortname": "drift",
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_mmin": 0.0,
       "parameter_mmax": 1.0,
       "parameter_unitstyle": 1,
       "parameter_initial": [
        0.25
       ]
      }
     },
     "parameter_enable": 1,
     "varname": "drift",
     "annotation_name": "drift",
     "annotation": "Tape-like pitch wobble in the tail."
    }
   },
   {
    "box": {
     "id": "driftm",
     "maxclass": "newobj",
     "patching_rect": [
      160,
      220,
      68,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "prepend drift"
    }
   },
   {
    "box": {
     "id": "tone",
     "maxclass": "live.dial",
     "patching_rect": [
      230,
      140,
      50,
      48
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "tone",
       "parameter_shortname": "tone",
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_mmin": 0.0,
       "parameter_mmax": 1.0,
       "parameter_unitstyle": 1,
       "parameter_initial": [
        0.5
       ]
      }
     },
     "parameter_enable": 1,
     "varname": "tone",
     "annotation_name": "tone",
     "annotation": "Centre is neutral. Left: fading notes get quieter and darker. Right: trims low frequencies."
    }
   },
   {
    "box": {
     "id": "tonem",
     "maxclass": "newobj",
     "patching_rect": [
      230,
      220,
      68,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "prepend tone"
    }
   },
   {
    "box": {
     "id": "haze",
     "maxclass": "live.dial",
     "patching_rect": [
      300,
      140,
      50,
      48
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "haze",
       "parameter_shortname": "haze",
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_mmin": 0.0,
       "parameter_mmax": 1.0,
       "parameter_unitstyle": 1,
       "parameter_initial": [
        0.0
       ]
      }
     },
     "parameter_enable": 1,
     "varname": "haze",
     "annotation_name": "haze",
     "annotation": "Granular layer. Low adds a few grains, maximum feeds the reverb grains only."
    }
   },
   {
    "box": {
     "id": "hazem",
     "maxclass": "newobj",
     "patching_rect": [
      300,
      220,
      68,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "prepend haze"
    }
   },
   {
    "box": {
     "id": "wet",
     "maxclass": "live.dial",
     "patching_rect": [
      370,
      140,
      50,
      48
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "wet",
       "parameter_shortname": "wet",
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_mmin": 0.0,
       "parameter_mmax": 1.0,
       "parameter_unitstyle": 1,
       "parameter_initial": [
        0.4
       ]
      }
     },
     "parameter_enable": 1,
     "varname": "wet",
     "annotation_name": "wet",
     "annotation": "Dry/wet balance. Maximum is reverb only."
    }
   },
   {
    "box": {
     "id": "wetm",
     "maxclass": "newobj",
     "patching_rect": [
      370,
      220,
      68,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "prepend wet"
    }
   },
   {
    "box": {
     "id": "character",
     "maxclass": "live.tab",
     "patching_rect": [
      460,
      145,
      240,
      22
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      ""
     ],
     "num_lines_patching": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "character",
       "parameter_shortname": "character",
       "parameter_initial_enable": 1,
       "parameter_type": 2,
       "parameter_enum": [
        "sunset",
        "night",
        "desert",
        "ocean"
       ],
       "parameter_mmax": 3,
       "parameter_initial": [
        0
       ]
      }
     },
     "parameter_enable": 1,
     "varname": "character",
     "annotation_name": "character",
     "annotation": "sunset: soft, glowing. night: deep, overlapping. desert: immediate, short grains. ocean: broad, fluid."
    }
   },
   {
    "box": {
     "id": "freeze",
     "maxclass": "live.text",
     "patching_rect": [
      460,
      185,
      115,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "text": "freeze tail",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "freeze",
       "parameter_shortname": "freeze",
       "parameter_initial_enable": 1,
       "parameter_type": 2,
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_mmax": 1,
       "parameter_initial": [
        0
       ]
      }
     },
     "parameter_enable": 1,
     "varname": "freeze",
     "texton": "freeze tail",
     "annotation_name": "freeze",
     "annotation": "freeze tail: holds the current reverb and takes no new input."
    }
   },
   {
    "box": {
     "id": "hazefreeze",
     "maxclass": "live.text",
     "patching_rect": [
      585,
      185,
      115,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "text": "freeze grains",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "hazefreeze",
       "parameter_shortname": "hazefreeze",
       "parameter_initial_enable": 1,
       "parameter_type": 2,
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_mmax": 1,
       "parameter_initial": [
        0
       ]
      }
     },
     "parameter_enable": 1,
     "varname": "hazefreeze",
     "texton": "freeze grains",
     "annotation_name": "hazefreeze",
     "annotation": "freeze grains: holds what the grains remember while you keep playing."
    }
   },
   {
    "box": {
     "id": "characterm",
     "maxclass": "newobj",
     "patching_rect": [
      460,
      260,
      128,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "prepend character"
    }
   },
   {
    "box": {
     "id": "freezem",
     "maxclass": "newobj",
     "patching_rect": [
      590,
      260,
      128,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "prepend freeze"
    }
   },
   {
    "box": {
     "id": "hazefreezem",
     "maxclass": "newobj",
     "patching_rect": [
      720,
      260,
      128,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "prepend hazefreeze"
    }
   },
   {
    "box": {
     "id": "infinite",
     "maxclass": "live.text",
     "patching_rect": [
      710,
      185,
      115,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "text": "infinite decay",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "infinite",
       "parameter_shortname": "infinite",
       "parameter_initial_enable": 1,
       "parameter_type": 2,
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_mmax": 1,
       "parameter_initial": [
        0
       ]
      }
     },
     "parameter_enable": 1,
     "varname": "infinite",
     "texton": "infinite decay",
     "annotation_name": "infinite",
     "annotation": "infinite decay: the tail never fades and new notes stack on it."
    }
   },
   {
    "box": {
     "id": "infinitem",
     "maxclass": "newobj",
     "patching_rect": [
      710,
      295,
      110,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "prepend infinite"
    }
   },
   {
    "box": {
     "id": "mono",
     "maxclass": "live.text",
     "patching_rect": [
      835,
      220,
      115,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "text": "mono input",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "mono",
       "parameter_shortname": "mono",
       "parameter_initial_enable": 1,
       "parameter_type": 2,
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_mmax": 1,
       "parameter_initial": [
        0
       ]
      }
     },
     "parameter_enable": 1,
     "varname": "mono",
     "texton": "mono input",
     "annotation_name": "mono",
     "annotation": "mono input: feeds both sides from the left input."
    }
   },
   {
    "box": {
     "id": "monom",
     "maxclass": "newobj",
     "patching_rect": [
      835,
      295,
      110,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "prepend mono"
    }
   },
   {
    "box": {
     "id": "blab",
     "maxclass": "comment",
     "patching_rect": [
      20,
      420,
      700,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "Preset B (morph blends from the top row to this one)"
    }
   },
   {
    "box": {
     "id": "bpre",
     "maxclass": "live.dial",
     "patching_rect": [
      20,
      450,
      50,
      48
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "bpre",
       "parameter_shortname": "bpre",
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_mmin": 0.0,
       "parameter_mmax": 1.0,
       "parameter_unitstyle": 1,
       "parameter_initial": [
        0.4
       ]
      }
     },
     "parameter_enable": 1,
     "varname": "bpre",
     "annotation_name": "bpre",
     "annotation": "Preset B. Gap between your note and the reverb, 0 to 250 ms."
    }
   },
   {
    "box": {
     "id": "bprem",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      530,
      68,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "prepend bpre"
    }
   },
   {
    "box": {
     "id": "bdecay",
     "maxclass": "live.dial",
     "patching_rect": [
      90,
      450,
      50,
      48
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "bdecay",
       "parameter_shortname": "bdecay",
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_mmin": 0.0,
       "parameter_mmax": 1.0,
       "parameter_unitstyle": 1,
       "parameter_initial": [
        0.85
       ]
      }
     },
     "parameter_enable": 1,
     "varname": "bdecay",
     "annotation_name": "bdecay",
     "annotation": "Preset B. How long the reverb lasts, about 0.4 to 40 s."
    }
   },
   {
    "box": {
     "id": "bdecaym",
     "maxclass": "newobj",
     "patching_rect": [
      90,
      530,
      68,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "prepend bdecay"
    }
   },
   {
    "box": {
     "id": "bdrift",
     "maxclass": "live.dial",
     "patching_rect": [
      160,
      450,
      50,
      48
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "bdrift",
       "parameter_shortname": "bdrift",
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_mmin": 0.0,
       "parameter_mmax": 1.0,
       "parameter_unitstyle": 1,
       "parameter_initial": [
        0.5
       ]
      }
     },
     "parameter_enable": 1,
     "varname": "bdrift",
     "annotation_name": "bdrift",
     "annotation": "Preset B. Tape-like pitch wobble in the tail."
    }
   },
   {
    "box": {
     "id": "bdriftm",
     "maxclass": "newobj",
     "patching_rect": [
      160,
      530,
      68,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "prepend bdrift"
    }
   },
   {
    "box": {
     "id": "btone",
     "maxclass": "live.dial",
     "patching_rect": [
      230,
      450,
      50,
      48
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "btone",
       "parameter_shortname": "btone",
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_mmin": 0.0,
       "parameter_mmax": 1.0,
       "parameter_unitstyle": 1,
       "parameter_initial": [
        0.2
       ]
      }
     },
     "parameter_enable": 1,
     "varname": "btone",
     "annotation_name": "btone",
     "annotation": "Preset B. Centre is neutral. Left: fading notes get quieter and darker. Right: trims low frequencies."
    }
   },
   {
    "box": {
     "id": "btonem",
     "maxclass": "newobj",
     "patching_rect": [
      230,
      530,
      68,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "prepend btone"
    }
   },
   {
    "box": {
     "id": "bhaze",
     "maxclass": "live.dial",
     "patching_rect": [
      300,
      450,
      50,
      48
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "bhaze",
       "parameter_shortname": "bhaze",
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_mmin": 0.0,
       "parameter_mmax": 1.0,
       "parameter_unitstyle": 1,
       "parameter_initial": [
        0.7
       ]
      }
     },
     "parameter_enable": 1,
     "varname": "bhaze",
     "annotation_name": "bhaze",
     "annotation": "Preset B. Granular layer. Low adds a few grains, maximum feeds the reverb grains only."
    }
   },
   {
    "box": {
     "id": "bhazem",
     "maxclass": "newobj",
     "patching_rect": [
      300,
      530,
      68,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "prepend bhaze"
    }
   },
   {
    "box": {
     "id": "bwet",
     "maxclass": "live.dial",
     "patching_rect": [
      370,
      450,
      50,
      48
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "bwet",
       "parameter_shortname": "bwet",
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_mmin": 0.0,
       "parameter_mmax": 1.0,
       "parameter_unitstyle": 1,
       "parameter_initial": [
        0.6
       ]
      }
     },
     "parameter_enable": 1,
     "varname": "bwet",
     "annotation_name": "bwet",
     "annotation": "Preset B. Dry/wet balance. Maximum is reverb only."
    }
   },
   {
    "box": {
     "id": "bwetm",
     "maxclass": "newobj",
     "patching_rect": [
      370,
      530,
      68,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "prepend bwet"
    }
   },
   {
    "box": {
     "id": "morph",
     "maxclass": "live.dial",
     "patching_rect": [
      440,
      450,
      50,
      48
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "morph",
       "parameter_shortname": "morph",
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_mmin": 0.0,
       "parameter_mmax": 1.0,
       "parameter_unitstyle": 1,
       "parameter_initial": [
        0.0
       ]
      }
     },
     "parameter_enable": 1,
     "varname": "morph",
     "annotation_name": "morph",
     "annotation": "Blends preset A (top controls) into preset B (lower row). CC 11 moves it in the standalone patch."
    }
   },
   {
    "box": {
     "id": "morphm",
     "maxclass": "newobj",
     "patching_rect": [
      440,
      530,
      68,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "prepend morph"
    }
   },
   {
    "box": {
     "id": "bcharacter",
     "maxclass": "live.tab",
     "patching_rect": [
      530,
      460,
      240,
      22
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      ""
     ],
     "num_lines_patching": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "bcharacter",
       "parameter_shortname": "bcharacter",
       "parameter_initial_enable": 1,
       "parameter_type": 2,
       "parameter_enum": [
        "sunset",
        "night",
        "desert",
        "ocean"
       ],
       "parameter_mmax": 3,
       "parameter_initial": [
        3
       ]
      }
     },
     "parameter_enable": 1,
     "varname": "bcharacter",
     "annotation_name": "bcharacter",
     "annotation": "Preset B. sunset: soft, glowing. night: deep, overlapping. desert: immediate, short grains. ocean: broad, fluid."
    }
   },
   {
    "box": {
     "id": "bcharacterm",
     "maxclass": "newobj",
     "patching_rect": [
      530,
      530,
      130,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "prepend bcharacter"
    }
   },
   {
    "box": {
     "id": "adc",
     "maxclass": "ezadc~",
     "patching_rect": [
      180,
      290,
      45,
      45
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "signal",
      "signal"
     ]
    }
   },
   {
    "box": {
     "id": "open",
     "maxclass": "message",
     "patching_rect": [
      260,
      260,
      40,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "open"
    }
   },
   {
    "box": {
     "id": "loop",
     "maxclass": "message",
     "patching_rect": [
      305,
      260,
      48,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "loop 1"
    }
   },
   {
    "box": {
     "id": "play",
     "maxclass": "toggle",
     "patching_rect": [
      360,
      260,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "sf",
     "maxclass": "newobj",
     "patching_rect": [
      260,
      290,
      75,
      22
     ],
     "numinlets": 2,
     "numoutlets": 3,
     "outlettype": [
      "signal",
      "signal",
      "bang"
     ],
     "text": "sfplay~ 2"
    }
   },
   {
    "box": {
     "id": "cc",
     "maxclass": "newobj",
     "patching_rect": [
      530,
      570,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "text": "ctlin 11"
    }
   },
   {
    "box": {
     "id": "ccs",
     "maxclass": "newobj",
     "patching_rect": [
      530,
      600,
      90,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "scale 0 127 0. 1."
    }
   },
   {
    "box": {
     "id": "dac",
     "maxclass": "ezdac~",
     "patching_rect": [
      20,
      380,
      45,
      45
     ],
     "numinlets": 2,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "overview",
     "maxclass": "comment",
     "patching_rect": [
      20,
      38,
      820,
      62
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "HAZEVERB is a stereo ambient reverb with a granular layer. Your signal goes through a short gap (pre), optionally gets broken into grains (haze), then into a long, gently drifting reverb. Tone shapes the tail, and wet blends it with your dry signal. Pick a character, then use the holds and morph to perform it.",
     "linecount": 4,
     "fontsize": 12
    }
   },
   {
    "box": {
     "id": "ghead",
     "maxclass": "comment",
     "patching_rect": [
      880,
      38,
      440,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "PARAMETERS",
     "fontface": 1,
     "fontsize": 13
    }
   },
   {
    "box": {
     "id": "g_pre",
     "maxclass": "comment",
     "patching_rect": [
      880,
      68,
      440,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "pre: Gap between your note and the reverb, 0 to 250 ms.",
     "linecount": 1,
     "fontsize": 12
    }
   },
   {
    "box": {
     "id": "g_decay",
     "maxclass": "comment",
     "patching_rect": [
      880,
      96,
      440,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "decay: How long the reverb lasts, about 0.4 to 40 s.",
     "linecount": 1,
     "fontsize": 12
    }
   },
   {
    "box": {
     "id": "g_drift",
     "maxclass": "comment",
     "patching_rect": [
      880,
      124,
      440,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "drift: Tape-like pitch wobble in the tail.",
     "linecount": 1,
     "fontsize": 12
    }
   },
   {
    "box": {
     "id": "g_tone",
     "maxclass": "comment",
     "patching_rect": [
      880,
      152,
      440,
      40
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "tone: Centre is neutral. Left: fading notes get quieter and darker. Right: trims low frequencies.",
     "linecount": 2,
     "fontsize": 12
    }
   },
   {
    "box": {
     "id": "g_haze",
     "maxclass": "comment",
     "patching_rect": [
      880,
      198,
      440,
      40
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "haze: Granular layer. Low adds a few grains, maximum feeds the reverb grains only.",
     "linecount": 2,
     "fontsize": 12
    }
   },
   {
    "box": {
     "id": "g_wet",
     "maxclass": "comment",
     "patching_rect": [
      880,
      244,
      440,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "wet: Dry/wet balance. Maximum is reverb only.",
     "linecount": 1,
     "fontsize": 12
    }
   },
   {
    "box": {
     "id": "g_character",
     "maxclass": "comment",
     "patching_rect": [
      880,
      272,
      440,
      40
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "character: sunset: soft, glowing. night: deep, overlapping. desert: immediate, short grains. ocean: broad, fluid.",
     "linecount": 2,
     "fontsize": 12
    }
   },
   {
    "box": {
     "id": "g_freeze",
     "maxclass": "comment",
     "patching_rect": [
      880,
      318,
      440,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "freeze tail: holds the current reverb and takes no new input.",
     "linecount": 1,
     "fontsize": 12
    }
   },
   {
    "box": {
     "id": "g_infinite",
     "maxclass": "comment",
     "patching_rect": [
      880,
      346,
      440,
      40
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "infinite decay: the tail never fades and new notes stack on it.",
     "linecount": 2,
     "fontsize": 12
    }
   },
   {
    "box": {
     "id": "g_hazefreeze",
     "maxclass": "comment",
     "patching_rect": [
      880,
      392,
      440,
      40
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "freeze grains: holds what the grains remember while you keep playing.",
     "linecount": 2,
     "fontsize": 12
    }
   },
   {
    "box": {
     "id": "g_morph",
     "maxclass": "comment",
     "patching_rect": [
      880,
      438,
      440,
      40
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "morph: Blends preset A (top controls) into preset B (lower row). CC 11 moves it in the standalone patch.",
     "linecount": 2,
     "fontsize": 12
    }
   },
   {
    "box": {
     "id": "g_mono",
     "maxclass": "comment",
     "patching_rect": [
      880,
      484,
      440,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "mono input: feeds both sides from the left input.",
     "linecount": 1,
     "fontsize": 12
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "source": [
      "pre",
      0
     ],
     "destination": [
      "prem",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "prem",
      0
     ],
     "destination": [
      "gen",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "decay",
      0
     ],
     "destination": [
      "decaym",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "decaym",
      0
     ],
     "destination": [
      "gen",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "drift",
      0
     ],
     "destination": [
      "driftm",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "driftm",
      0
     ],
     "destination": [
      "gen",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tone",
      0
     ],
     "destination": [
      "tonem",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tonem",
      0
     ],
     "destination": [
      "gen",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "haze",
      0
     ],
     "destination": [
      "hazem",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "hazem",
      0
     ],
     "destination": [
      "gen",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wet",
      0
     ],
     "destination": [
      "wetm",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wetm",
      0
     ],
     "destination": [
      "gen",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "character",
      0
     ],
     "destination": [
      "characterm",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "characterm",
      0
     ],
     "destination": [
      "gen",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "freeze",
      0
     ],
     "destination": [
      "freezem",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "freezem",
      0
     ],
     "destination": [
      "gen",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "hazefreeze",
      0
     ],
     "destination": [
      "hazefreezem",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "hazefreezem",
      0
     ],
     "destination": [
      "gen",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "infinite",
      0
     ],
     "destination": [
      "infinitem",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "infinitem",
      0
     ],
     "destination": [
      "gen",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "mono",
      0
     ],
     "destination": [
      "monom",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "monom",
      0
     ],
     "destination": [
      "gen",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "bpre",
      0
     ],
     "destination": [
      "bprem",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "bprem",
      0
     ],
     "destination": [
      "gen",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "bdecay",
      0
     ],
     "destination": [
      "bdecaym",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "bdecaym",
      0
     ],
     "destination": [
      "gen",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "bdrift",
      0
     ],
     "destination": [
      "bdriftm",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "bdriftm",
      0
     ],
     "destination": [
      "gen",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "btone",
      0
     ],
     "destination": [
      "btonem",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "btonem",
      0
     ],
     "destination": [
      "gen",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "bhaze",
      0
     ],
     "destination": [
      "bhazem",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "bhazem",
      0
     ],
     "destination": [
      "gen",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "bwet",
      0
     ],
     "destination": [
      "bwetm",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "bwetm",
      0
     ],
     "destination": [
      "gen",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "morph",
      0
     ],
     "destination": [
      "morphm",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "morphm",
      0
     ],
     "destination": [
      "gen",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "bcharacter",
      0
     ],
     "destination": [
      "bcharacterm",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "bcharacterm",
      0
     ],
     "destination": [
      "gen",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "adc",
      0
     ],
     "destination": [
      "gen",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "adc",
      1
     ],
     "destination": [
      "gen",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "open",
      0
     ],
     "destination": [
      "sf",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "loop",
      0
     ],
     "destination": [
      "sf",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "play",
      0
     ],
     "destination": [
      "sf",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "sf",
      0
     ],
     "destination": [
      "gen",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "sf",
      1
     ],
     "destination": [
      "gen",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "cc",
      0
     ],
     "destination": [
      "ccs",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ccs",
      0
     ],
     "destination": [
      "morph",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "gen",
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
      "gen",
      1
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