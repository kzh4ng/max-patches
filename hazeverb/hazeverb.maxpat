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
   1000,
   620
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
      240,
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
      50,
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
     "varname": "pre"
    }
   },
   {
    "box": {
     "id": "prem",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      130,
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
      50,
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
     "varname": "decay"
    }
   },
   {
    "box": {
     "id": "decaym",
     "maxclass": "newobj",
     "patching_rect": [
      90,
      130,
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
      50,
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
     "varname": "drift"
    }
   },
   {
    "box": {
     "id": "driftm",
     "maxclass": "newobj",
     "patching_rect": [
      160,
      130,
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
      50,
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
     "varname": "tone"
    }
   },
   {
    "box": {
     "id": "tonem",
     "maxclass": "newobj",
     "patching_rect": [
      230,
      130,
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
      50,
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
     "varname": "haze"
    }
   },
   {
    "box": {
     "id": "hazem",
     "maxclass": "newobj",
     "patching_rect": [
      300,
      130,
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
      50,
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
     "varname": "wet"
    }
   },
   {
    "box": {
     "id": "wetm",
     "maxclass": "newobj",
     "patching_rect": [
      370,
      130,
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
      55,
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
     "varname": "character"
    }
   },
   {
    "box": {
     "id": "freeze",
     "maxclass": "live.text",
     "patching_rect": [
      460,
      95,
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
     "texton": "freeze tail"
    }
   },
   {
    "box": {
     "id": "hazefreeze",
     "maxclass": "live.text",
     "patching_rect": [
      585,
      95,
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
     "texton": "freeze grains"
    }
   },
   {
    "box": {
     "id": "characterm",
     "maxclass": "newobj",
     "patching_rect": [
      460,
      170,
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
      170,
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
      170,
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
      95,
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
     "texton": "infinite decay"
    }
   },
   {
    "box": {
     "id": "infinitem",
     "maxclass": "newobj",
     "patching_rect": [
      710,
      205,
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
      130,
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
     "texton": "mono input"
    }
   },
   {
    "box": {
     "id": "monom",
     "maxclass": "newobj",
     "patching_rect": [
      835,
      205,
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
      330,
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
      360,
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
     "varname": "bpre"
    }
   },
   {
    "box": {
     "id": "bprem",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      440,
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
      360,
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
     "varname": "bdecay"
    }
   },
   {
    "box": {
     "id": "bdecaym",
     "maxclass": "newobj",
     "patching_rect": [
      90,
      440,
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
      360,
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
     "varname": "bdrift"
    }
   },
   {
    "box": {
     "id": "bdriftm",
     "maxclass": "newobj",
     "patching_rect": [
      160,
      440,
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
      360,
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
     "varname": "btone"
    }
   },
   {
    "box": {
     "id": "btonem",
     "maxclass": "newobj",
     "patching_rect": [
      230,
      440,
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
      360,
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
     "varname": "bhaze"
    }
   },
   {
    "box": {
     "id": "bhazem",
     "maxclass": "newobj",
     "patching_rect": [
      300,
      440,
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
      360,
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
     "varname": "bwet"
    }
   },
   {
    "box": {
     "id": "bwetm",
     "maxclass": "newobj",
     "patching_rect": [
      370,
      440,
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
      360,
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
     "varname": "morph"
    }
   },
   {
    "box": {
     "id": "morphm",
     "maxclass": "newobj",
     "patching_rect": [
      440,
      440,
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
      370,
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
     "varname": "bcharacter"
    }
   },
   {
    "box": {
     "id": "bcharacterm",
     "maxclass": "newobj",
     "patching_rect": [
      530,
      440,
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
      200,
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
      170,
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
      170,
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
      170,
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
      200,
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
      480,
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
      510,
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
      290,
      45,
      45
     ],
     "numinlets": 2,
     "numoutlets": 0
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