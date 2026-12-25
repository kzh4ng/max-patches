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
   320,
   200
  ],
  "boxes": [
   {
    "box": {
     "id": "title",
     "maxclass": "comment",
     "patching_rect": [
      20,
      8,
      300,
      30
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "UNDERTOW",
     "fontsize": 20,
     "fontface": 1
    }
   },
   {
    "box": {
     "id": "overview",
     "maxclass": "comment",
     "patching_rect": [
      20,
      44,
      700,
      40
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "A vibrato and chorus that wanders at random instead of cycling. Your signal runs through a short clocked delay whose speed keeps drifting, then a low-pass filter that opens when you play and closes as notes fade."
    }
   },
   {
    "box": {
     "id": "p_rate",
     "maxclass": "live.dial",
     "patching_rect": [
      20,
      100,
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
       "parameter_longname": "p_rate",
       "parameter_shortname": "rate",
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
     "varname": "p_rate",
     "annotation_name": "rate",
     "annotation": "rate: How often the pitch drifts to a new random spot, from about every 4 s to 25 times a second.",
     "presentation": 1,
     "presentation_rect": [
      8,
      8,
      50,
      48
     ]
    }
   },
   {
    "box": {
     "id": "p_rate_m",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      158,
      118,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "prepend p_rate"
    }
   },
   {
    "box": {
     "id": "p_damp",
     "maxclass": "live.dial",
     "patching_rect": [
      150,
      100,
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
       "parameter_longname": "p_damp",
       "parameter_shortname": "damp",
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
     "varname": "p_damp",
     "annotation_name": "damp",
     "annotation": "damp: How slowly it gets there. Low is sudden, high is a slow lean. High rate and high damp together nearly cancel out, as on the pedal.",
     "presentation": 1,
     "presentation_rect": [
      66,
      8,
      50,
      48
     ]
    }
   },
   {
    "box": {
     "id": "p_damp_m",
     "maxclass": "newobj",
     "patching_rect": [
      150,
      158,
      118,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "prepend p_damp"
    }
   },
   {
    "box": {
     "id": "p_depth",
     "maxclass": "live.dial",
     "patching_rect": [
      280,
      100,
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
       "parameter_longname": "p_depth",
       "parameter_shortname": "depth",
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
     "varname": "p_depth",
     "annotation_name": "depth",
     "annotation": "depth: How far the delay time moves. Weighted toward subtle: less is more.",
     "presentation": 1,
     "presentation_rect": [
      124,
      8,
      50,
      48
     ]
    }
   },
   {
    "box": {
     "id": "p_depth_m",
     "maxclass": "newobj",
     "patching_rect": [
      280,
      158,
      118,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "prepend p_depth"
    }
   },
   {
    "box": {
     "id": "p_lpg",
     "maxclass": "live.dial",
     "patching_rect": [
      410,
      100,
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
       "parameter_longname": "p_lpg",
       "parameter_shortname": "lpg",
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
     "varname": "p_lpg",
     "annotation_name": "lpg",
     "annotation": "lpg: How much your playing opens the low-pass filter. Low is dark, chokes quiet notes and shortens sustain. High is brighter and shows more hiss.",
     "presentation": 1,
     "presentation_rect": [
      8,
      70,
      50,
      48
     ]
    }
   },
   {
    "box": {
     "id": "p_lpg_m",
     "maxclass": "newobj",
     "patching_rect": [
      410,
      158,
      118,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "prepend p_lpg"
    }
   },
   {
    "box": {
     "id": "p_mix",
     "maxclass": "live.dial",
     "patching_rect": [
      540,
      100,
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
       "parameter_longname": "p_mix",
       "parameter_shortname": "mix",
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
     "varname": "p_mix",
     "annotation_name": "mix",
     "annotation": "mix: Fully right is vibrato. Back it off to add dry signal and get chorus. Slow, high-damp movement is only heard with some dry in.",
     "presentation": 1,
     "presentation_rect": [
      66,
      70,
      50,
      48
     ]
    }
   },
   {
    "box": {
     "id": "p_mix_m",
     "maxclass": "newobj",
     "patching_rect": [
      540,
      158,
      118,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "prepend p_mix"
    }
   },
   {
    "box": {
     "id": "volume",
     "maxclass": "live.dial",
     "patching_rect": [
      670,
      100,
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
        0.5
       ]
      }
     },
     "parameter_enable": 1,
     "varname": "volume",
     "annotation_name": "volume",
     "annotation": "volume: Output level. Unity at noon, +12 dB at full.",
     "presentation": 1,
     "presentation_rect": [
      124,
      70,
      50,
      48
     ]
    }
   },
   {
    "box": {
     "id": "volume_m",
     "maxclass": "newobj",
     "patching_rect": [
      670,
      158,
      118,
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
     "id": "lpgadj",
     "maxclass": "live.dial",
     "patching_rect": [
      20,
      200,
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
       "parameter_longname": "lpgadj",
       "parameter_shortname": "lpg adjust",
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
     "varname": "lpgadj",
     "annotation_name": "lpg adjust",
     "annotation": "lpg adjust: The filter's resting frequency, 80 Hz to 1.2 kHz. Set it with mix full, lpg and depth at zero.",
     "presentation": 1,
     "presentation_rect": [
      190,
      8,
      60,
      48
     ]
    }
   },
   {
    "box": {
     "id": "lpgadj_m",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      258,
      118,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "prepend lpgadj"
    }
   },
   {
    "box": {
     "id": "hiss",
     "maxclass": "live.dial",
     "patching_rect": [
      150,
      200,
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
       "parameter_longname": "hiss",
       "parameter_shortname": "hiss",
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
     "varname": "hiss",
     "annotation_name": "hiss",
     "annotation": "hiss: Noise from the delay chip, heard as the filter opens. Extra: not a control on the pedal.",
     "presentation": 1,
     "presentation_rect": [
      256,
      8,
      50,
      48
     ]
    }
   },
   {
    "box": {
     "id": "hiss_m",
     "maxclass": "newobj",
     "patching_rect": [
      150,
      258,
      118,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "prepend hiss"
    }
   },
   {
    "box": {
     "id": "boost",
     "maxclass": "live.text",
     "patching_rect": [
      280,
      228,
      90,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "text": "boost",
     "texton": "boost",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "boost",
       "parameter_shortname": "boost",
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
     "varname": "boost",
     "annotation_name": "boost",
     "annotation": "boost: +6 dB into the preamp, which rounds off when pushed. On by default, as on the pedal.",
     "presentation": 1,
     "presentation_rect": [
      190,
      76,
      54,
      20
     ]
    }
   },
   {
    "box": {
     "id": "boost_m",
     "maxclass": "newobj",
     "patching_rect": [
      280,
      258,
      118,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "prepend boost"
    }
   },
   {
    "box": {
     "id": "pad",
     "maxclass": "live.text",
     "patching_rect": [
      410,
      228,
      90,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "text": "pad",
     "texton": "pad",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "pad",
       "parameter_shortname": "pad",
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
     "varname": "pad",
     "annotation_name": "pad",
     "annotation": "pad: -6 dB for line-level sources. On by default here (off on the pedal), because Ableton is line level. Turn it off for more drive or a quiet guitar.",
     "presentation": 1,
     "presentation_rect": [
      252,
      76,
      54,
      20
     ]
    }
   },
   {
    "box": {
     "id": "pad_m",
     "maxclass": "newobj",
     "patching_rect": [
      410,
      258,
      118,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "text": "prepend pad"
    }
   },
   {
    "box": {
     "id": "fxbypass",
     "maxclass": "live.text",
     "patching_rect": [
      540,
      228,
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
       "parameter_shortname": "bypass",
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
     "annotation_name": "bypass",
     "annotation": "bypass: Your clean input passes straight through.",
     "presentation": 1,
     "presentation_rect": [
      190,
      136,
      116,
      20
     ]
    }
   },
   {
    "box": {
     "id": "fxbypass_m",
     "maxclass": "newobj",
     "patching_rect": [
      540,
      258,
      118,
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
     "id": "iomode",
     "maxclass": "live.tab",
     "patching_rect": [
      670,
      228,
      210,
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
       "parameter_shortname": "routing",
       "parameter_initial_enable": 1,
       "parameter_type": 2,
       "parameter_enum": [
        "mono",
        "stereo",
        "wide"
       ],
       "parameter_mmax": 2,
       "parameter_initial": [
        1
       ]
      }
     },
     "parameter_enable": 1,
     "varname": "iomode",
     "annotation_name": "routing",
     "annotation": "routing: mono is the pedal. stereo moves both sides together. wide gives each side its own random drift. Stereo and wide are extras.",
     "presentation": 1,
     "presentation_rect": [
      8,
      136,
      166,
      20
     ]
    }
   },
   {
    "box": {
     "id": "iomode_m",
     "maxclass": "newobj",
     "patching_rect": [
      670,
      258,
      118,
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
     "id": "gen",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      320,
      130,
      22
     ],
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "signal",
      "signal"
     ],
     "text": "gen~ undertow"
    }
   },
   {
    "box": {
     "id": "h_mod",
     "maxclass": "comment",
     "patching_rect": [
      20,
      470,
      140,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "MOVEMENT",
     "fontface": 1
    }
   },
   {
    "box": {
     "id": "h_tone",
     "maxclass": "comment",
     "patching_rect": [
      165,
      470,
      140,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "TONE AND OUTPUT",
     "fontface": 1
    }
   },
   {
    "box": {
     "id": "h_in",
     "maxclass": "comment",
     "patching_rect": [
      310,
      470,
      140,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "INSIDE THE BOX",
     "fontface": 1
    }
   },
   {
    "box": {
     "id": "h_route",
     "maxclass": "comment",
     "patching_rect": [
      455,
      470,
      140,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "ROUTING",
     "fontface": 1
    }
   },
   {
    "box": {
     "id": "l_audio",
     "maxclass": "comment",
     "patching_rect": [
      600,
      470,
      140,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "audio",
     "fontface": 1
    }
   },
   {
    "box": {
     "id": "l_file",
     "maxclass": "comment",
     "patching_rect": [
      745,
      470,
      140,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "file",
     "fontface": 1
    }
   },
   {
    "box": {
     "id": "g_head",
     "maxclass": "comment",
     "patching_rect": [
      960,
      8,
      300,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "CONTROLS",
     "fontface": 1
    }
   },
   {
    "box": {
     "id": "g_p_rate",
     "maxclass": "comment",
     "patching_rect": [
      960,
      36,
      390,
      36
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "rate: How often the pitch drifts to a new random spot, from about every 4 s to 25 times a second.",
     "fontsize": 11
    }
   },
   {
    "box": {
     "id": "g_p_damp",
     "maxclass": "comment",
     "patching_rect": [
      960,
      76,
      390,
      51
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "damp: How slowly it gets there. Low is sudden, high is a slow lean. High rate and high damp together nearly cancel out, as on the pedal.",
     "fontsize": 11
    }
   },
   {
    "box": {
     "id": "g_p_depth",
     "maxclass": "comment",
     "patching_rect": [
      960,
      131,
      390,
      36
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "depth: How far the delay time moves. Weighted toward subtle: less is more.",
     "fontsize": 11
    }
   },
   {
    "box": {
     "id": "g_p_lpg",
     "maxclass": "comment",
     "patching_rect": [
      960,
      171,
      390,
      51
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "lpg: How much your playing opens the low-pass filter. Low is dark, chokes quiet notes and shortens sustain. High is brighter and shows more hiss.",
     "fontsize": 11
    }
   },
   {
    "box": {
     "id": "g_p_mix",
     "maxclass": "comment",
     "patching_rect": [
      960,
      226,
      390,
      51
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "mix: Fully right is vibrato. Back it off to add dry signal and get chorus. Slow, high-damp movement is only heard with some dry in.",
     "fontsize": 11
    }
   },
   {
    "box": {
     "id": "g_volume",
     "maxclass": "comment",
     "patching_rect": [
      960,
      281,
      390,
      21
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "volume: Output level. Unity at noon, +12 dB at full.",
     "fontsize": 11
    }
   },
   {
    "box": {
     "id": "g_boost",
     "maxclass": "comment",
     "patching_rect": [
      960,
      306,
      390,
      36
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "boost: +6 dB into the preamp, which rounds off when pushed. On by default, as on the pedal.",
     "fontsize": 11
    }
   },
   {
    "box": {
     "id": "g_pad",
     "maxclass": "comment",
     "patching_rect": [
      960,
      346,
      390,
      51
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "pad: -6 dB for line-level sources. On by default here (off on the pedal), because Ableton is line level. Turn it off for more drive or a quiet guitar.",
     "fontsize": 11
    }
   },
   {
    "box": {
     "id": "g_lpgadj",
     "maxclass": "comment",
     "patching_rect": [
      960,
      401,
      390,
      36
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "lpg adjust: The filter's resting frequency, 80 Hz to 1.2 kHz. Set it with mix full, lpg and depth at zero.",
     "fontsize": 11
    }
   },
   {
    "box": {
     "id": "g_hiss",
     "maxclass": "comment",
     "patching_rect": [
      960,
      441,
      390,
      36
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "hiss: Noise from the delay chip, heard as the filter opens. Extra: not a control on the pedal.",
     "fontsize": 11
    }
   },
   {
    "box": {
     "id": "g_iomode",
     "maxclass": "comment",
     "patching_rect": [
      960,
      481,
      390,
      51
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "routing: mono is the pedal. stereo moves both sides together. wide gives each side its own random drift. Stereo and wide are extras.",
     "fontsize": 11
    }
   },
   {
    "box": {
     "id": "g_fxbypass",
     "maxclass": "comment",
     "patching_rect": [
      960,
      536,
      390,
      21
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "bypass: Your clean input passes straight through.",
     "fontsize": 11
    }
   },
   {
    "box": {
     "id": "g_try",
     "maxclass": "comment",
     "patching_rect": [
      960,
      561,
      390,
      51
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "Try: tape wobble, all as loaded. Drifting chorus: damp 0.85, depth 0.9, mix 0.5. Nervous: rate 0.75, damp 0.2, depth 0.5. Choked and dark: lpg 0.2.",
     "fontsize": 11
    }
   },
   {
    "box": {
     "id": "pin",
     "maxclass": "newobj",
     "patching_rect": [
      180,
      320,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "signal",
      "signal"
     ],
     "text": "plugin~"
    }
   },
   {
    "box": {
     "id": "pout",
     "maxclass": "newobj",
     "patching_rect": [
      20,
      380,
      60,
      22
     ],
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "signal",
      "signal"
     ],
     "text": "plugout~"
    }
   },
   {
    "box": {
     "id": "l_m4l",
     "maxclass": "comment",
     "patching_rect": [
      260,
      320,
      500,
      40
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "text": "Max for Live: paste into a blank Max Audio Effect, replacing its plugin~ and plugout~, and turn on Open in Presentation."
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "source": [
      "p_rate",
      0
     ],
     "destination": [
      "p_rate_m",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p_rate_m",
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
      "p_damp",
      0
     ],
     "destination": [
      "p_damp_m",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p_damp_m",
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
      "p_depth",
      0
     ],
     "destination": [
      "p_depth_m",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p_depth_m",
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
      "p_lpg",
      0
     ],
     "destination": [
      "p_lpg_m",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p_lpg_m",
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
      "p_mix",
      0
     ],
     "destination": [
      "p_mix_m",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p_mix_m",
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
      "lpgadj",
      0
     ],
     "destination": [
      "lpgadj_m",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "lpgadj_m",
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
      "hiss",
      0
     ],
     "destination": [
      "hiss_m",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "hiss_m",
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
      "boost",
      0
     ],
     "destination": [
      "boost_m",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "boost_m",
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
      "pad",
      0
     ],
     "destination": [
      "pad_m",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pad_m",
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
      "pin",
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
      "pin",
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
      "pout",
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
      "pout",
      1
     ]
    }
   }
  ],
  "openinpresentation": 1
 }
}