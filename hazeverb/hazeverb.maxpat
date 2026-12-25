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
   40,
   70,
   1060,
   660
  ],
  "boxes": [
   {
    "box": {
     "id": "title",
     "maxclass": "comment",
     "patching_rect": [
      20,
      8,
      900,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "HAZEVERB",
     "fontsize": 20,
     "fontface": 1,
     "presentation": 1,
     "presentation_rect": [
      16,
      6,
      220,
      30
     ]
    }
   },
   {
    "box": {
     "id": "overview",
     "maxclass": "comment",
     "patching_rect": [
      20,
      42,
      900,
      58
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "A stereo ambient reverb. A note can stay close, drift out of focus, dissolve into grains or hang in the air while you play on. Your signal passes through haze (grains), drift and tone, then into the reverb. The mix mode decides how the two are blended.",
     "linecount": 3,
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      16,
      36,
      600,
      44
     ]
    }
   },
   {
    "box": {
     "id": "ingain",
     "maxclass": "live.dial",
     "patching_rect": [
      20,
      110,
      56,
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
       "parameter_longname": "ingain",
       "parameter_shortname": "input",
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
     "varname": "ingain",
     "annotation_name": "ingain",
     "annotation": "Input gain, 0 to +20 dB.",
     "presentation": 1,
     "presentation_rect": [
      20,
      142,
      56,
      48
     ]
    }
   },
   {
    "box": {
     "id": "ingain_m",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      165,
      110,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "prepend ingain"
    }
   },
   {
    "box": {
     "id": "pre",
     "maxclass": "live.dial",
     "patching_rect": [
      150,
      110,
      56,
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
        0.0
       ]
      }
     },
     "parameter_enable": 1,
     "varname": "pre",
     "annotation_name": "pre",
     "annotation": "Gap between your note and the first bloom of reverb, up to 250 ms. Does not delay the direct signal.",
     "presentation": 1,
     "presentation_rect": [
      106,
      142,
      56,
      48
     ]
    }
   },
   {
    "box": {
     "id": "pre_m",
     "maxclass": "newobj",
     "patching_rect": [
      150,
      165,
      110,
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
     "id": "wet",
     "maxclass": "live.dial",
     "patching_rect": [
      280,
      110,
      56,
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
       "parameter_shortname": "reverb",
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
     "varname": "wet",
     "annotation_name": "wet",
     "annotation": "REVERB. In dry/wet: direct to reverb only. In send and wet send: how much enters the reverb; existing tails keep ringing.",
     "presentation": 1,
     "presentation_rect": [
      192,
      142,
      56,
      48
     ]
    }
   },
   {
    "box": {
     "id": "wet_m",
     "maxclass": "newobj",
     "patching_rect": [
      280,
      165,
      110,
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
     "id": "decay",
     "maxclass": "live.dial",
     "patching_rect": [
      410,
      110,
      56,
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
        0.5
       ]
      }
     },
     "parameter_enable": 1,
     "varname": "decay",
     "annotation_name": "decay",
     "annotation": "How long the space remembers, about 0.4 to 40 s.",
     "presentation": 1,
     "presentation_rect": [
      278,
      142,
      56,
      48
     ]
    }
   },
   {
    "box": {
     "id": "decay_m",
     "maxclass": "newobj",
     "patching_rect": [
      410,
      165,
      110,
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
      540,
      110,
      56,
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
        0.15
       ]
      }
     },
     "parameter_enable": 1,
     "varname": "drift",
     "annotation_name": "drift",
     "annotation": "Tape-like pitch movement on your signal and the tail. Off when fully down. Feels different in each character.",
     "presentation": 1,
     "presentation_rect": [
      364,
      142,
      56,
      48
     ]
    }
   },
   {
    "box": {
     "id": "drift_m",
     "maxclass": "newobj",
     "patching_rect": [
      540,
      165,
      110,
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
      670,
      110,
      56,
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
     "annotation": "Neutral at centre. Left: a low-pass gate follows your playing; fully left fades out playing and haze while the tail rings on. Right: cuts some lows.",
     "presentation": 1,
     "presentation_rect": [
      450,
      142,
      56,
      48
     ]
    }
   },
   {
    "box": {
     "id": "tone_m",
     "maxclass": "newobj",
     "patching_rect": [
      670,
      165,
      110,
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
     "id": "volume",
     "maxclass": "live.dial",
     "patching_rect": [
      800,
      110,
      56,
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
       "parameter_longname": "volume",
       "parameter_shortname": "volume",
       "parameter_initial_enable": 1,
       "parameter_type": 0,
       "parameter_mmin": 0.0,
       "parameter_mmax": 1.0,
       "parameter_unitstyle": 1,
       "parameter_initial": [
        1.0
       ]
      }
     },
     "parameter_enable": 1,
     "varname": "volume",
     "annotation_name": "volume",
     "annotation": "Final output level. Not stored in the preset.",
     "presentation": 1,
     "presentation_rect": [
      536,
      142,
      56,
      48
     ]
    }
   },
   {
    "box": {
     "id": "volume_m",
     "maxclass": "newobj",
     "patching_rect": [
      800,
      165,
      110,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "prepend volume"
    }
   },
   {
    "box": {
     "id": "l_char",
     "maxclass": "comment",
     "patching_rect": [
      20,
      205,
      90,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "character",
     "presentation": 1,
     "presentation_rect": [
      16,
      202,
      64,
      20
     ]
    }
   },
   {
    "box": {
     "id": "character",
     "maxclass": "live.tab",
     "patching_rect": [
      110,
      205,
      260,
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
     "annotation": "sunset: soft glow. night: overlapping, blurred. desert: immediate attack. ocean: broad and fluid.",
     "presentation": 1,
     "presentation_rect": [
      90,
      200,
      300,
      24
     ]
    }
   },
   {
    "box": {
     "id": "l_haze",
     "maxclass": "comment",
     "patching_rect": [
      400,
      205,
      50,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "haze",
     "presentation": 1,
     "presentation_rect": [
      16,
      232,
      64,
      20
     ]
    }
   },
   {
    "box": {
     "id": "hazesel",
     "maxclass": "live.tab",
     "patching_rect": [
      450,
      205,
      300,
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
       "parameter_longname": "hazesel",
       "parameter_shortname": "hazesel",
       "parameter_initial_enable": 1,
       "parameter_type": 2,
       "parameter_enum": [
        "off",
        "low",
        "medium",
        "high",
        "full"
       ],
       "parameter_mmax": 4,
       "parameter_initial": [
        0
       ]
      }
     },
     "parameter_enable": 1,
     "varname": "hazesel",
     "annotation_name": "haze",
     "annotation": "Granular layer. off, low and medium add grains, high pushes them forward, full is grains only with your clean signal muted.",
     "presentation": 1,
     "presentation_rect": [
      90,
      230,
      360,
      24
     ]
    }
   },
   {
    "box": {
     "id": "character_m",
     "maxclass": "newobj",
     "patching_rect": [
      110,
      235,
      121,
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
     "id": "hz_x",
     "maxclass": "newobj",
     "patching_rect": [
      450,
      235,
      50,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "* 0.25"
    }
   },
   {
    "box": {
     "id": "haze_m",
     "maxclass": "newobj",
     "patching_rect": [
      510,
      235,
      86,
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
     "id": "l_hold",
     "maxclass": "comment",
     "patching_rect": [
      20,
      275,
      90,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "hold"
    }
   },
   {
    "box": {
     "id": "freeze",
     "maxclass": "live.text",
     "patching_rect": [
      110,
      275,
      110,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "text": "freeze",
     "texton": "freeze",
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
     "annotation_name": "freeze",
     "annotation": "freeze: holds the tail. New notes stay audible but do not enter it. Turns infinite off.",
     "presentation": 1,
     "presentation_rect": [
      20,
      290,
      112,
      26
     ]
    }
   },
   {
    "box": {
     "id": "infinite",
     "maxclass": "live.text",
     "patching_rect": [
      240,
      275,
      110,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "text": "infinite",
     "texton": "infinite",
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
     "annotation_name": "infinite",
     "annotation": "infinite: the tail sustains and new notes build into it. Overrides decay. Turns freeze off.",
     "presentation": 1,
     "presentation_rect": [
      140,
      290,
      112,
      26
     ]
    }
   },
   {
    "box": {
     "id": "hazefreeze",
     "maxclass": "live.text",
     "patching_rect": [
      370,
      275,
      110,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "text": "grain freeze",
     "texton": "grain freeze",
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
     "annotation_name": "hazefreeze",
     "annotation": "grain freeze: holds the grain memory while everything else stays live.",
     "presentation": 1,
     "presentation_rect": [
      260,
      290,
      112,
      26
     ]
    }
   },
   {
    "box": {
     "id": "preset",
     "maxclass": "live.text",
     "patching_rect": [
      500,
      275,
      110,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "text": "preset",
     "texton": "preset",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "preset",
       "parameter_shortname": "preset",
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
     "varname": "preset",
     "annotation_name": "preset",
     "annotation": "preset: glides to the saved sound over 1 s, and back again.",
     "presentation": 1,
     "presentation_rect": [
      20,
      362,
      100,
      26
     ]
    }
   },
   {
    "box": {
     "id": "freeze_m",
     "maxclass": "newobj",
     "patching_rect": [
      110,
      305,
      100,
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
     "id": "infinite_m",
     "maxclass": "newobj",
     "patching_rect": [
      240,
      305,
      114,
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
     "id": "hazefreeze_m",
     "maxclass": "newobj",
     "patching_rect": [
      370,
      305,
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
     "id": "freeze_sel",
     "maxclass": "newobj",
     "patching_rect": [
      640,
      305,
      45,
      22
     ],
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "text": "sel 1"
    }
   },
   {
    "box": {
     "id": "freeze_off",
     "maxclass": "message",
     "patching_rect": [
      640,
      335,
      28,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "0"
    }
   },
   {
    "box": {
     "id": "infinite_sel",
     "maxclass": "newobj",
     "patching_rect": [
      730,
      305,
      45,
      22
     ],
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "text": "sel 1"
    }
   },
   {
    "box": {
     "id": "infinite_off",
     "maxclass": "message",
     "patching_rect": [
      730,
      335,
      28,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "0"
    }
   },
   {
    "box": {
     "id": "save",
     "maxclass": "textbutton",
     "patching_rect": [
      640,
      275,
      110,
      22
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      ""
     ],
     "text": "save preset",
     "annotation_name": "save",
     "annotation": "save preset: stores pre, reverb, decay, drift, tone, haze and character.",
     "presentation": 1,
     "presentation_rect": [
      128,
      362,
      100,
      26
     ]
    }
   },
   {
    "box": {
     "id": "release",
     "maxclass": "textbutton",
     "patching_rect": [
      770,
      275,
      110,
      22
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      ""
     ],
     "text": "release all",
     "annotation_name": "release",
     "annotation": "release all: turns every hold off.",
     "presentation": 1,
     "presentation_rect": [
      400,
      290,
      110,
      26
     ]
    }
   },
   {
    "box": {
     "id": "rel_t",
     "maxclass": "newobj",
     "patching_rect": [
      820,
      305,
      70,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "text": "t b b"
    }
   },
   {
    "box": {
     "id": "rel_0",
     "maxclass": "message",
     "patching_rect": [
      820,
      335,
      28,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "0"
    }
   },
   {
    "box": {
     "id": "pr_msg",
     "maxclass": "message",
     "patching_rect": [
      500,
      335,
      62,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "$1 1000"
    }
   },
   {
    "box": {
     "id": "pr_line",
     "maxclass": "newobj",
     "patching_rect": [
      500,
      365,
      50,
      22
     ],
     "numinlets": 3,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "text": "line 0."
    }
   },
   {
    "box": {
     "id": "l_setup",
     "maxclass": "comment",
     "patching_rect": [
      20,
      405,
      90,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "setup"
    }
   },
   {
    "box": {
     "id": "mixmode",
     "maxclass": "live.tab",
     "patching_rect": [
      110,
      405,
      230,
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
       "parameter_longname": "mixmode",
       "parameter_shortname": "mixmode",
       "parameter_initial_enable": 1,
       "parameter_type": 2,
       "parameter_enum": [
        "dry/wet",
        "send",
        "wet send"
       ],
       "parameter_mmax": 2,
       "parameter_initial": [
        0
       ]
      }
     },
     "parameter_enable": 1,
     "varname": "mixmode",
     "annotation_name": "mixmode",
     "annotation": "Mix mode: dry/wet for inserts, send keeps the direct level, wet send is for aux sends.",
     "presentation": 1,
     "presentation_rect": [
      20,
      554,
      230,
      24
     ]
    }
   },
   {
    "box": {
     "id": "iomode",
     "maxclass": "live.tab",
     "patching_rect": [
      360,
      405,
      290,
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
       "parameter_longname": "iomode",
       "parameter_shortname": "iomode",
       "parameter_initial_enable": 1,
       "parameter_type": 2,
       "parameter_enum": [
        "mono/mono",
        "mono/stereo",
        "stereo"
       ],
       "parameter_mmax": 2,
       "parameter_initial": [
        2
       ]
      }
     },
     "parameter_enable": 1,
     "varname": "iomode",
     "annotation_name": "iomode",
     "annotation": "Routing: mono in/out, mono in with stereo out, or stereo.",
     "presentation": 1,
     "presentation_rect": [
      262,
      554,
      290,
      24
     ]
    }
   },
   {
    "box": {
     "id": "fxbypass",
     "maxclass": "live.text",
     "patching_rect": [
      670,
      405,
      90,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "text": "bypass",
     "texton": "bypass",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "fxbypass",
       "parameter_shortname": "fxbypass",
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
     "varname": "fxbypass",
     "annotation_name": "fxbypass",
     "annotation": "bypass: your clean input passes through.",
     "presentation": 1,
     "presentation_rect": [
      20,
      586,
      100,
      24
     ]
    }
   },
   {
    "box": {
     "id": "trails",
     "maxclass": "live.text",
     "patching_rect": [
      770,
      405,
      90,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "text": "trails",
     "texton": "trails",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "trails",
       "parameter_shortname": "trails",
       "parameter_initial_enable": 1,
       "parameter_type": 2,
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_mmax": 1,
       "parameter_initial": [
        1
       ]
      }
     },
     "parameter_enable": 1,
     "varname": "trails",
     "annotation_name": "trails",
     "annotation": "trails: on lets the tail ring out in bypass, off cuts it.",
     "presentation": 1,
     "presentation_rect": [
      128,
      586,
      100,
      24
     ]
    }
   },
   {
    "box": {
     "id": "mixmode_m",
     "maxclass": "newobj",
     "patching_rect": [
      110,
      435,
      107,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "prepend mixmode"
    }
   },
   {
    "box": {
     "id": "iomode_m",
     "maxclass": "newobj",
     "patching_rect": [
      360,
      435,
      100,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "prepend iomode"
    }
   },
   {
    "box": {
     "id": "fxbypass_m",
     "maxclass": "newobj",
     "patching_rect": [
      670,
      435,
      114,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "prepend fxbypass"
    }
   },
   {
    "box": {
     "id": "trails_m",
     "maxclass": "newobj",
     "patching_rect": [
      790,
      435,
      100,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "prepend trails"
    }
   },
   {
    "box": {
     "id": "l_saved",
     "maxclass": "comment",
     "patching_rect": [
      20,
      480,
      600,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "Saved preset (set by save preset, or edit here). The morph knob moves between the controls above and these."
    }
   },
   {
    "box": {
     "id": "morph",
     "maxclass": "live.dial",
     "patching_rect": [
      20,
      510,
      56,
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
     "annotation": "Expression: sweeps from the current controls to the saved preset.",
     "presentation": 1,
     "presentation_rect": [
      250,
      350,
      56,
      48
     ]
    }
   },
   {
    "box": {
     "id": "morph_m",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      565,
      93,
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
     "id": "bpre",
     "maxclass": "live.dial",
     "patching_rect": [
      150,
      510,
      56,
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
       "parameter_shortname": "pre",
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
     "presentation": 1,
     "presentation_rect": [
      20,
      406,
      56,
      48
     ]
    }
   },
   {
    "box": {
     "id": "bpre_m",
     "maxclass": "newobj",
     "patching_rect": [
      150,
      565,
      86,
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
     "id": "bwet",
     "maxclass": "live.dial",
     "patching_rect": [
      280,
      510,
      56,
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
       "parameter_shortname": "reverb",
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
     "presentation": 1,
     "presentation_rect": [
      106,
      406,
      56,
      48
     ]
    }
   },
   {
    "box": {
     "id": "bwet_m",
     "maxclass": "newobj",
     "patching_rect": [
      280,
      565,
      86,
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
     "id": "bdecay",
     "maxclass": "live.dial",
     "patching_rect": [
      410,
      510,
      56,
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
       "parameter_shortname": "decay",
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
     "presentation": 1,
     "presentation_rect": [
      192,
      406,
      56,
      48
     ]
    }
   },
   {
    "box": {
     "id": "bdecay_m",
     "maxclass": "newobj",
     "patching_rect": [
      410,
      565,
      100,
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
      540,
      510,
      56,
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
       "parameter_shortname": "drift",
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
     "presentation": 1,
     "presentation_rect": [
      278,
      406,
      56,
      48
     ]
    }
   },
   {
    "box": {
     "id": "bdrift_m",
     "maxclass": "newobj",
     "patching_rect": [
      540,
      565,
      100,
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
      670,
      510,
      56,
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
       "parameter_shortname": "tone",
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
     "presentation": 1,
     "presentation_rect": [
      364,
      406,
      56,
      48
     ]
    }
   },
   {
    "box": {
     "id": "btone_m",
     "maxclass": "newobj",
     "patching_rect": [
      670,
      565,
      93,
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
     "id": "l_bchar",
     "maxclass": "comment",
     "patching_rect": [
      20,
      605,
      90,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "character",
     "presentation": 1,
     "presentation_rect": [
      16,
      466,
      64,
      20
     ]
    }
   },
   {
    "box": {
     "id": "bcharacter",
     "maxclass": "live.tab",
     "patching_rect": [
      110,
      605,
      260,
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
     "presentation": 1,
     "presentation_rect": [
      90,
      464,
      300,
      24
     ]
    }
   },
   {
    "box": {
     "id": "l_bhaze",
     "maxclass": "comment",
     "patching_rect": [
      400,
      605,
      50,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "haze",
     "presentation": 1,
     "presentation_rect": [
      16,
      496,
      64,
      20
     ]
    }
   },
   {
    "box": {
     "id": "bhazesel",
     "maxclass": "live.tab",
     "patching_rect": [
      450,
      605,
      300,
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
       "parameter_longname": "bhazesel",
       "parameter_shortname": "bhazesel",
       "parameter_initial_enable": 1,
       "parameter_type": 2,
       "parameter_enum": [
        "off",
        "low",
        "medium",
        "high",
        "full"
       ],
       "parameter_mmax": 4,
       "parameter_initial": [
        3
       ]
      }
     },
     "parameter_enable": 1,
     "varname": "bhazesel",
     "presentation": 1,
     "presentation_rect": [
      90,
      494,
      360,
      24
     ]
    }
   },
   {
    "box": {
     "id": "bcharacter_m",
     "maxclass": "newobj",
     "patching_rect": [
      110,
      635,
      128,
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
     "id": "bhz_x",
     "maxclass": "newobj",
     "patching_rect": [
      450,
      635,
      50,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "* 0.25"
    }
   },
   {
    "box": {
     "id": "bhaze_m",
     "maxclass": "newobj",
     "patching_rect": [
      510,
      635,
      93,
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
     "id": "st_pre",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      675,
      60,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "float"
    }
   },
   {
    "box": {
     "id": "st_wet",
     "maxclass": "newobj",
     "patching_rect": [
      95,
      675,
      60,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "float"
    }
   },
   {
    "box": {
     "id": "st_decay",
     "maxclass": "newobj",
     "patching_rect": [
      170,
      675,
      60,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "float"
    }
   },
   {
    "box": {
     "id": "st_drift",
     "maxclass": "newobj",
     "patching_rect": [
      245,
      675,
      60,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "float"
    }
   },
   {
    "box": {
     "id": "st_tone",
     "maxclass": "newobj",
     "patching_rect": [
      320,
      675,
      60,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "float"
    }
   },
   {
    "box": {
     "id": "st_character",
     "maxclass": "newobj",
     "patching_rect": [
      395,
      675,
      60,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "int"
    }
   },
   {
    "box": {
     "id": "st_hazesel",
     "maxclass": "newobj",
     "patching_rect": [
      470,
      675,
      60,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "int"
    }
   },
   {
    "box": {
     "id": "gen",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      720,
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
     "id": "g_head",
     "maxclass": "comment",
     "patching_rect": [
      960,
      42,
      460,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "PARAMETERS",
     "fontface": 1,
     "fontsize": 13,
     "presentation": 1,
     "presentation_rect": [
      650,
      8,
      380,
      20
     ]
    }
   },
   {
    "box": {
     "id": "g_ingain",
     "maxclass": "comment",
     "patching_rect": [
      960,
      70,
      460,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "input: Input gain, 0 to +20 dB.",
     "linecount": 1,
     "fontsize": 11,
     "presentation": 1,
     "presentation_rect": [
      650,
      34,
      390,
      19
     ]
    }
   },
   {
    "box": {
     "id": "g_pre",
     "maxclass": "comment",
     "patching_rect": [
      960,
      95,
      460,
      40
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "pre: Gap between your note and the first bloom of reverb, up to 250 ms. Does not delay the direct signal.",
     "linecount": 2,
     "fontsize": 11,
     "presentation": 1,
     "presentation_rect": [
      650,
      59,
      390,
      34
     ]
    }
   },
   {
    "box": {
     "id": "g_wet",
     "maxclass": "comment",
     "patching_rect": [
      960,
      138,
      460,
      40
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "reverb: REVERB. In dry/wet: direct to reverb only. In send and wet send: how much enters the reverb; existing tails keep ringing.",
     "linecount": 2,
     "fontsize": 11,
     "presentation": 1,
     "presentation_rect": [
      650,
      99,
      390,
      49
     ]
    }
   },
   {
    "box": {
     "id": "g_decay",
     "maxclass": "comment",
     "patching_rect": [
      960,
      181,
      460,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "decay: How long the space remembers, about 0.4 to 40 s.",
     "linecount": 1,
     "fontsize": 11,
     "presentation": 1,
     "presentation_rect": [
      650,
      154,
      390,
      19
     ]
    }
   },
   {
    "box": {
     "id": "g_drift",
     "maxclass": "comment",
     "patching_rect": [
      960,
      206,
      460,
      40
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "drift: Tape-like pitch movement on your signal and the tail. Off when fully down. Feels different in each character.",
     "linecount": 2,
     "fontsize": 11,
     "presentation": 1,
     "presentation_rect": [
      650,
      179,
      390,
      34
     ]
    }
   },
   {
    "box": {
     "id": "g_tone",
     "maxclass": "comment",
     "patching_rect": [
      960,
      249,
      460,
      58
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "tone: Neutral at centre. Left: a low-pass gate follows your playing; fully left fades out playing and haze while the tail rings on. Right: cuts some lows.",
     "linecount": 3,
     "fontsize": 11,
     "presentation": 1,
     "presentation_rect": [
      650,
      219,
      390,
      49
     ]
    }
   },
   {
    "box": {
     "id": "g_volume",
     "maxclass": "comment",
     "patching_rect": [
      960,
      310,
      460,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "volume: Final output level. Not stored in the preset.",
     "linecount": 1,
     "fontsize": 11,
     "presentation": 1,
     "presentation_rect": [
      650,
      274,
      390,
      19
     ]
    }
   },
   {
    "box": {
     "id": "g_character",
     "maxclass": "comment",
     "patching_rect": [
      960,
      335,
      460,
      40
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "sunset: soft glow. night: overlapping, blurred. desert: immediate attack. ocean: broad and fluid.",
     "linecount": 2,
     "fontsize": 11,
     "presentation": 1,
     "presentation_rect": [
      650,
      299,
      390,
      34
     ]
    }
   },
   {
    "box": {
     "id": "g_haze",
     "maxclass": "comment",
     "patching_rect": [
      960,
      378,
      460,
      40
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "haze: Granular layer. off, low and medium add grains, high pushes them forward, full is grains only with your clean signal muted.",
     "linecount": 2,
     "fontsize": 11,
     "presentation": 1,
     "presentation_rect": [
      650,
      339,
      390,
      49
     ]
    }
   },
   {
    "box": {
     "id": "g_freeze",
     "maxclass": "comment",
     "patching_rect": [
      960,
      421,
      460,
      40
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "freeze: holds the tail. New notes stay audible but do not enter it. Turns infinite off.",
     "linecount": 2,
     "fontsize": 11,
     "presentation": 1,
     "presentation_rect": [
      650,
      394,
      390,
      34
     ]
    }
   },
   {
    "box": {
     "id": "g_infinite",
     "maxclass": "comment",
     "patching_rect": [
      960,
      464,
      460,
      40
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "infinite: the tail sustains and new notes build into it. Overrides decay. Turns freeze off.",
     "linecount": 2,
     "fontsize": 11,
     "presentation": 1,
     "presentation_rect": [
      650,
      434,
      390,
      34
     ]
    }
   },
   {
    "box": {
     "id": "g_hazefreeze",
     "maxclass": "comment",
     "patching_rect": [
      960,
      507,
      460,
      40
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "grain freeze: holds the grain memory while everything else stays live.",
     "linecount": 2,
     "fontsize": 11,
     "presentation": 1,
     "presentation_rect": [
      650,
      474,
      390,
      34
     ]
    }
   },
   {
    "box": {
     "id": "g_preset",
     "maxclass": "comment",
     "patching_rect": [
      960,
      550,
      460,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "preset: glides to the saved sound over 1 s, and back again.",
     "linecount": 1,
     "fontsize": 11,
     "presentation": 1,
     "presentation_rect": [
      650,
      514,
      390,
      19
     ]
    }
   },
   {
    "box": {
     "id": "g_save",
     "maxclass": "comment",
     "patching_rect": [
      960,
      575,
      460,
      40
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "save preset: stores pre, reverb, decay, drift, tone, haze and character.",
     "linecount": 2,
     "fontsize": 11,
     "presentation": 1,
     "presentation_rect": [
      650,
      539,
      390,
      34
     ]
    }
   },
   {
    "box": {
     "id": "g_release",
     "maxclass": "comment",
     "patching_rect": [
      960,
      618,
      460,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "release all: turns every hold off.",
     "linecount": 1,
     "fontsize": 11,
     "presentation": 1,
     "presentation_rect": [
      650,
      579,
      390,
      19
     ]
    }
   },
   {
    "box": {
     "id": "g_mixmode",
     "maxclass": "comment",
     "patching_rect": [
      960,
      643,
      460,
      40
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "Mix mode: dry/wet for inserts, send keeps the direct level, wet send is for aux sends.",
     "linecount": 2,
     "fontsize": 11,
     "presentation": 1,
     "presentation_rect": [
      650,
      604,
      390,
      34
     ]
    }
   },
   {
    "box": {
     "id": "g_iomode",
     "maxclass": "comment",
     "patching_rect": [
      960,
      686,
      460,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "Routing: mono in/out, mono in with stereo out, or stereo.",
     "linecount": 1,
     "fontsize": 11,
     "presentation": 1,
     "presentation_rect": [
      650,
      644,
      390,
      19
     ]
    }
   },
   {
    "box": {
     "id": "g_fxbypass",
     "maxclass": "comment",
     "patching_rect": [
      960,
      711,
      460,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "bypass: your clean input passes through.",
     "linecount": 1,
     "fontsize": 11,
     "presentation": 1,
     "presentation_rect": [
      650,
      669,
      390,
      19
     ]
    }
   },
   {
    "box": {
     "id": "g_trails",
     "maxclass": "comment",
     "patching_rect": [
      960,
      736,
      460,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "trails: on lets the tail ring out in bypass, off cuts it.",
     "linecount": 1,
     "fontsize": 11,
     "presentation": 1,
     "presentation_rect": [
      650,
      694,
      390,
      19
     ]
    }
   },
   {
    "box": {
     "id": "g_morph",
     "maxclass": "comment",
     "patching_rect": [
      960,
      761,
      460,
      40
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "morph: Expression: sweeps from the current controls to the saved preset.",
     "linecount": 2,
     "fontsize": 11,
     "presentation": 1,
     "presentation_rect": [
      650,
      719,
      390,
      34
     ]
    }
   },
   {
    "box": {
     "id": "adc",
     "maxclass": "ezadc~",
     "patching_rect": [
      180,
      720,
      45,
      45
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "signal",
      "signal"
     ],
     "presentation": 1,
     "presentation_rect": [
      64,
      80,
      30,
      30
     ]
    }
   },
   {
    "box": {
     "id": "open",
     "maxclass": "message",
     "patching_rect": [
      250,
      720,
      40,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "open",
     "presentation": 1,
     "presentation_rect": [
      190,
      84,
      44,
      22
     ]
    }
   },
   {
    "box": {
     "id": "loop",
     "maxclass": "message",
     "patching_rect": [
      300,
      720,
      48,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "loop 1",
     "presentation": 1,
     "presentation_rect": [
      238,
      84,
      52,
      22
     ]
    }
   },
   {
    "box": {
     "id": "play",
     "maxclass": "toggle",
     "patching_rect": [
      360,
      720,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "presentation": 1,
     "presentation_rect": [
      294,
      83,
      24,
      24
     ]
    }
   },
   {
    "box": {
     "id": "sf",
     "maxclass": "newobj",
     "patching_rect": [
      250,
      750,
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
     "id": "dac",
     "maxclass": "ezdac~",
     "patching_rect": [
      20,
      760,
      45,
      45
     ],
     "numinlets": 2,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      102,
      80,
      30,
      30
     ]
    }
   },
   {
    "box": {
     "id": "l_io",
     "maxclass": "comment",
     "patching_rect": [
      400,
      720,
      460,
      58
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "Mic or line in: the left button. File: open, loop 1, then the toggle. Sound out: the speaker button. Use headphones with a mic.",
     "linecount": 3
    }
   },
   {
    "box": {
     "id": "l_midi",
     "maxclass": "comment",
     "patching_rect": [
      20,
      820,
      860,
      40
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "MIDI as on the pedal: CC 1 expression, 7 volume, 11 input level, 69 grain freeze, 70 character, 73 pre, 74 tone, 75 decay, 77 drift, 80 bypass, 91 reverb, 94 haze; program change.",
     "linecount": 2
    }
   },
   {
    "box": {
     "id": "cc1",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      870,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "text": "ctlin 1"
    }
   },
   {
    "box": {
     "id": "cc1_op",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      898,
      110,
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
     "id": "cc7",
     "maxclass": "newobj",
     "patching_rect": [
      160,
      870,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "text": "ctlin 7"
    }
   },
   {
    "box": {
     "id": "cc7_op",
     "maxclass": "newobj",
     "patching_rect": [
      160,
      898,
      110,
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
     "id": "cc73",
     "maxclass": "newobj",
     "patching_rect": [
      300,
      870,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "text": "ctlin 73"
    }
   },
   {
    "box": {
     "id": "cc73_op",
     "maxclass": "newobj",
     "patching_rect": [
      300,
      898,
      110,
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
     "id": "cc75",
     "maxclass": "newobj",
     "patching_rect": [
      440,
      870,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "text": "ctlin 75"
    }
   },
   {
    "box": {
     "id": "cc75_op",
     "maxclass": "newobj",
     "patching_rect": [
      440,
      898,
      110,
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
     "id": "cc77",
     "maxclass": "newobj",
     "patching_rect": [
      580,
      870,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "text": "ctlin 77"
    }
   },
   {
    "box": {
     "id": "cc77_op",
     "maxclass": "newobj",
     "patching_rect": [
      580,
      898,
      110,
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
     "id": "cc91",
     "maxclass": "newobj",
     "patching_rect": [
      720,
      870,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "text": "ctlin 91"
    }
   },
   {
    "box": {
     "id": "cc91_op",
     "maxclass": "newobj",
     "patching_rect": [
      720,
      898,
      110,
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
     "id": "cc74",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      930,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "text": "ctlin 74"
    }
   },
   {
    "box": {
     "id": "cc74_op",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      958,
      110,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "scale 0 126 0. 1."
    }
   },
   {
    "box": {
     "id": "cc69",
     "maxclass": "newobj",
     "patching_rect": [
      160,
      930,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "text": "ctlin 69"
    }
   },
   {
    "box": {
     "id": "cc69_op",
     "maxclass": "newobj",
     "patching_rect": [
      160,
      958,
      110,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "> 63"
    }
   },
   {
    "box": {
     "id": "cc70",
     "maxclass": "newobj",
     "patching_rect": [
      300,
      930,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "text": "ctlin 70"
    }
   },
   {
    "box": {
     "id": "cc70_op",
     "maxclass": "newobj",
     "patching_rect": [
      300,
      958,
      110,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "/ 32"
    }
   },
   {
    "box": {
     "id": "cc80",
     "maxclass": "newobj",
     "patching_rect": [
      440,
      930,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "text": "ctlin 80"
    }
   },
   {
    "box": {
     "id": "cc80_op",
     "maxclass": "newobj",
     "patching_rect": [
      440,
      958,
      110,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "< 64"
    }
   },
   {
    "box": {
     "id": "cc94",
     "maxclass": "newobj",
     "patching_rect": [
      580,
      930,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "text": "ctlin 94"
    }
   },
   {
    "box": {
     "id": "cc94_op",
     "maxclass": "newobj",
     "patching_rect": [
      580,
      958,
      110,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "expr ($i1>25)+($i1>51)+($i1>76)+($i1>102)"
    }
   },
   {
    "box": {
     "id": "cc11",
     "maxclass": "newobj",
     "patching_rect": [
      740,
      930,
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
     "id": "cc11_op",
     "maxclass": "newobj",
     "patching_rect": [
      740,
      958,
      110,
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
     "id": "pg",
     "maxclass": "newobj",
     "patching_rect": [
      870,
      930,
      50,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "text": "pgmin"
    }
   },
   {
    "box": {
     "id": "pg_op",
     "maxclass": "newobj",
     "patching_rect": [
      870,
      958,
      40,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "> 1"
    }
   },
   {
    "box": {
     "id": "invol_m",
     "maxclass": "newobj",
     "patching_rect": [
      740,
      986,
      100,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "prepend invol"
    }
   },
   {
    "box": {
     "id": "h_sound",
     "maxclass": "comment",
     "patching_rect": [
      0,
      0,
      10,
      10
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "SOUND",
     "fontface": 1,
     "hidden": 1,
     "presentation": 1,
     "presentation_rect": [
      16,
      120,
      200,
      20
     ]
    }
   },
   {
    "box": {
     "id": "h_hold",
     "maxclass": "comment",
     "patching_rect": [
      0,
      0,
      10,
      10
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "HOLD",
     "fontface": 1,
     "hidden": 1,
     "presentation": 1,
     "presentation_rect": [
      16,
      268,
      200,
      20
     ]
    }
   },
   {
    "box": {
     "id": "h_preset",
     "maxclass": "comment",
     "patching_rect": [
      0,
      0,
      10,
      10
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "SAVED PRESET (morph moves toward it)",
     "fontface": 1,
     "hidden": 1,
     "presentation": 1,
     "presentation_rect": [
      16,
      328,
      300,
      20
     ]
    }
   },
   {
    "box": {
     "id": "h_setup",
     "maxclass": "comment",
     "patching_rect": [
      0,
      0,
      10,
      10
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "SETUP",
     "fontface": 1,
     "hidden": 1,
     "presentation": 1,
     "presentation_rect": [
      16,
      532,
      200,
      20
     ]
    }
   },
   {
    "box": {
     "id": "l_audio",
     "maxclass": "comment",
     "patching_rect": [
      0,
      0,
      10,
      10
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "audio",
     "fontface": 1,
     "hidden": 1,
     "presentation": 1,
     "presentation_rect": [
      16,
      84,
      44,
      20
     ]
    }
   },
   {
    "box": {
     "id": "l_file",
     "maxclass": "comment",
     "patching_rect": [
      0,
      0,
      10,
      10
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "file",
     "fontface": 1,
     "hidden": 1,
     "presentation": 1,
     "presentation_rect": [
      156,
      84,
      30,
      20
     ]
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "source": [
      "ingain",
      0
     ],
     "destination": [
      "ingain_m",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ingain_m",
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
      "pre",
      0
     ],
     "destination": [
      "pre_m",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pre_m",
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
      "wet_m",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wet_m",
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
      "decay_m",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "decay_m",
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
      "drift_m",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "drift_m",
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
      "tone_m",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tone_m",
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
      "volume",
      0
     ],
     "destination": [
      "volume_m",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "volume_m",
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
      "character_m",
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
      "hazesel",
      0
     ],
     "destination": [
      "hz_x",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "haze_m",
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
      "hz_x",
      0
     ],
     "destination": [
      "haze_m",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "freeze_m",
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
      "freeze_m",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "infinite_m",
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
      "infinite_m",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "hazefreeze_m",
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
      "hazefreeze_m",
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
      "freeze_sel",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "freeze_sel",
      0
     ],
     "destination": [
      "freeze_off",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "freeze_off",
      0
     ],
     "destination": [
      "infinite",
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
      "infinite_sel",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "infinite_sel",
      0
     ],
     "destination": [
      "infinite_off",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "infinite_off",
      0
     ],
     "destination": [
      "freeze",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "release",
      0
     ],
     "destination": [
      "rel_t",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rel_t",
      0
     ],
     "destination": [
      "rel_0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rel_0",
      0
     ],
     "destination": [
      "freeze",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rel_0",
      0
     ],
     "destination": [
      "infinite",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rel_0",
      0
     ],
     "destination": [
      "hazefreeze",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rel_0",
      0
     ],
     "destination": [
      "preset",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "preset",
      0
     ],
     "destination": [
      "pr_msg",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pr_msg",
      0
     ],
     "destination": [
      "pr_line",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pr_line",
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
      "mixmode_m",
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
      "mixmode",
      0
     ],
     "destination": [
      "mixmode_m",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "iomode_m",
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
      "iomode",
      0
     ],
     "destination": [
      "iomode_m",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fxbypass_m",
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
      "fxbypass",
      0
     ],
     "destination": [
      "fxbypass_m",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "trails_m",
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
      "trails",
      0
     ],
     "destination": [
      "trails_m",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "morph_m",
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
      "morph_m",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "bpre_m",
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
      "bpre_m",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "bwet_m",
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
      "bwet_m",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "bdecay_m",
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
      "bdecay_m",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "bdrift_m",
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
      "bdrift_m",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "btone_m",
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
      "btone_m",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "bcharacter_m",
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
      "bcharacter_m",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "bhaze_m",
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
      "bhazesel",
      0
     ],
     "destination": [
      "bhz_x",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "bhz_x",
      0
     ],
     "destination": [
      "bhaze_m",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pre",
      0
     ],
     "destination": [
      "st_pre",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "save",
      0
     ],
     "destination": [
      "st_pre",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "st_pre",
      0
     ],
     "destination": [
      "bpre",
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
      "st_wet",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "save",
      0
     ],
     "destination": [
      "st_wet",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "st_wet",
      0
     ],
     "destination": [
      "bwet",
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
      "st_decay",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "save",
      0
     ],
     "destination": [
      "st_decay",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "st_decay",
      0
     ],
     "destination": [
      "bdecay",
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
      "st_drift",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "save",
      0
     ],
     "destination": [
      "st_drift",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "st_drift",
      0
     ],
     "destination": [
      "bdrift",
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
      "st_tone",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "save",
      0
     ],
     "destination": [
      "st_tone",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "st_tone",
      0
     ],
     "destination": [
      "btone",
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
      "st_character",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "save",
      0
     ],
     "destination": [
      "st_character",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "st_character",
      0
     ],
     "destination": [
      "bcharacter",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "hazesel",
      0
     ],
     "destination": [
      "st_hazesel",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "save",
      0
     ],
     "destination": [
      "st_hazesel",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "st_hazesel",
      0
     ],
     "destination": [
      "bhazesel",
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
   },
   {
    "patchline": {
     "source": [
      "cc1",
      0
     ],
     "destination": [
      "cc1_op",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "cc1_op",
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
      "cc7",
      0
     ],
     "destination": [
      "cc7_op",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "cc7_op",
      0
     ],
     "destination": [
      "volume",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "cc73",
      0
     ],
     "destination": [
      "cc73_op",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "cc73_op",
      0
     ],
     "destination": [
      "pre",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "cc75",
      0
     ],
     "destination": [
      "cc75_op",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "cc75_op",
      0
     ],
     "destination": [
      "decay",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "cc77",
      0
     ],
     "destination": [
      "cc77_op",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "cc77_op",
      0
     ],
     "destination": [
      "drift",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "cc91",
      0
     ],
     "destination": [
      "cc91_op",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "cc91_op",
      0
     ],
     "destination": [
      "wet",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "cc74",
      0
     ],
     "destination": [
      "cc74_op",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "cc74_op",
      0
     ],
     "destination": [
      "tone",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "cc69",
      0
     ],
     "destination": [
      "cc69_op",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "cc69_op",
      0
     ],
     "destination": [
      "hazefreeze",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "cc70",
      0
     ],
     "destination": [
      "cc70_op",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "cc70_op",
      0
     ],
     "destination": [
      "character",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "cc80",
      0
     ],
     "destination": [
      "cc80_op",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "cc80_op",
      0
     ],
     "destination": [
      "fxbypass",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "cc94",
      0
     ],
     "destination": [
      "cc94_op",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "cc94_op",
      0
     ],
     "destination": [
      "hazesel",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "cc11",
      0
     ],
     "destination": [
      "cc11_op",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "cc11_op",
      0
     ],
     "destination": [
      "invol_m",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "invol_m",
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
      "pg",
      0
     ],
     "destination": [
      "pg_op",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pg_op",
      0
     ],
     "destination": [
      "preset",
      0
     ]
    }
   }
  ],
  "openinpresentation": 1
 }
}