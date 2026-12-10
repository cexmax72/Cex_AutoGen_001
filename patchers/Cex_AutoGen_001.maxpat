{
	"patcher": {
		"fileversion": 1,
		"appversion": {
			"major": 9,
			"minor": 0,
			"revision": 0,
			"architecture": "x64",
			"modernui": 1
		},
		"classnamespace": "box",
		"rect": [
			60,
			60,
			1000,
			500
		],
		"default_fontsize": 12,
		"gridsize": [
			15,
			15
		],
		"boxes": [
			{
				"box": {
					"maxclass": "comment",
					"text": "Cex_AutoGen_001",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20,
						20,
						160,
						20
					],
					"fontsize": 16,
					"id": "obj-1",
					"varname": "ui_1",
					"presentation": 1,
					"presentation_rect": [
						10,
						8,
						160,
						24
					]
				}
			},
			{
				"box": {
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"parameter_enable": 1,
					"mode": 1,
					"text": "Play",
					"texton": "Play",
					"patching_rect": [
						20,
						60,
						50,
						20
					],
					"varname": "play",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"val1",
								"val2"
							],
							"parameter_longname": "play",
							"parameter_shortname": "play",
							"parameter_type": 2,
							"parameter_mmax": 1,
							"parameter_modmode": 0
						}
					},
					"activebgoncolor": [
						0.36,
						0.7,
						0.3,
						1
					],
					"id": "obj-2",
					"hint": "Start / stop the generative engine (Launchpad: top row, button 1)",
					"presentation": 1,
					"presentation_rect": [
						180,
						10,
						50,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "live.numbox",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						80,
						60,
						44,
						15
					],
					"varname": "bpm",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "bpm",
							"parameter_shortname": "BPM",
							"parameter_type": 1,
							"parameter_mmin": 20,
							"parameter_mmax": 300,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								114
							],
							"parameter_unitstyle": 0,
							"parameter_modmode": 0
						}
					},
					"id": "obj-3",
					"hint": "Tempo in BPM (Roto-Control Engine bank, knob 1; Launchpad: top row, buttons 3 and 4)",
					"presentation": 1,
					"presentation_rect": [
						240,
						12,
						44,
						15
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "BPM",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						130,
						60,
						40,
						20
					],
					"id": "obj-4",
					"varname": "ui_2",
					"presentation": 1,
					"presentation_rect": [
						286,
						10,
						40,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "bar 1 · beat 1",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20,
						100,
						140,
						20
					],
					"textcolor": [
						0.6,
						0.6,
						0.6,
						1
					],
					"id": "obj-5",
					"hint": "Position: bar and beat",
					"varname": "ui_3",
					"presentation": 1,
					"presentation_rect": [
						330,
						10,
						130,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						170,
						100,
						240,
						20
					],
					"textcolor": [
						0.9,
						0.66,
						0.14,
						1
					],
					"id": "obj-6",
					"hint": "Note set playing now and the four notes of the chord",
					"varname": "ui_4",
					"presentation": 1,
					"presentation_rect": [
						460,
						10,
						260,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "ezdac~",
					"numinlets": 2,
					"numoutlets": 0,
					"patching_rect": [
						420,
						60,
						45,
						45
					],
					"id": "obj-7",
					"varname": "ui_5",
					"presentation": 1,
					"presentation_rect": [
						820,
						2,
						32,
						32
					]
				}
			},
			{
				"box": {
					"maxclass": "live.tab",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"parameter_enable": 1,
					"num_lines_patching": 1,
					"num_lines_presentation": 1,
					"patching_rect": [
						480,
						60,
						120,
						20
					],
					"varname": "layout",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"Rack",
								"Orbit"
							],
							"parameter_longname": "layout",
							"parameter_shortname": "layout",
							"parameter_type": 2,
							"parameter_mmax": 1,
							"parameter_unitstyle": 9,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"id": "obj-8",
					"hint": "Rack = mixer strips, Orbit = generative engine in the middle (Launchpad: top row, buttons 5 and 6)",
					"presentation": 1,
					"presentation_rect": [
						870,
						10,
						120,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "v8 ag_engine.js",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						""
					],
					"patching_rect": [
						20,
						200,
						117,
						22
					],
					"id": "obj-9"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "metro 131.58",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20,
						160,
						96,
						22
					],
					"id": "obj-10"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend play",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20,
						130,
						96,
						22
					],
					"id": "obj-11"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend bpm",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						80,
						130,
						89,
						22
					],
					"id": "obj-12"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route postxt chordtxt",
					"numinlets": 2,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						""
					],
					"patching_rect": [
						200,
						240,
						159,
						22
					],
					"id": "obj-13"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend set",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						200,
						270,
						89,
						22
					],
					"id": "obj-14"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend set",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						300,
						270,
						89,
						22
					],
					"id": "obj-15"
				}
			},
			{
				"box": {
					"maxclass": "v8ui",
					"filename": "ag_keys.js",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"parameter_enable": 0,
					"patching_rect": [
						20,
						300,
						420,
						44
					],
					"textfile": {
						"filename": "ag_keys.js",
						"flags": 0,
						"embed": 0,
						"autowatch": 1
					},
					"id": "obj-16",
					"varname": "keys",
					"hint": "Note sets A and B: click a note to turn it on or off. The engine alternates the two sets every Chord Div beats",
					"presentation": 1,
					"presentation_rect": [
						10,
						40,
						420,
						44
					]
				}
			},
			{
				"box": {
					"maxclass": "live.numbox",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						460,
						300,
						44,
						15
					],
					"varname": "stepdiv",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "stepdiv",
							"parameter_shortname": "Step Div",
							"parameter_type": 1,
							"parameter_mmin": 1,
							"parameter_mmax": 32,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								8
							],
							"parameter_unitstyle": 0,
							"parameter_modmode": 0
						}
					},
					"id": "obj-17",
					"hint": "The four sequencers advance every this many beats (new chord)",
					"presentation": 1,
					"presentation_rect": [
						480,
						42,
						44,
						15
					]
				}
			},
			{
				"box": {
					"maxclass": "live.numbox",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						520,
						300,
						44,
						15
					],
					"varname": "chorddiv",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "chorddiv",
							"parameter_shortname": "Chord Div",
							"parameter_type": 1,
							"parameter_mmin": 1,
							"parameter_mmax": 64,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								16
							],
							"parameter_unitstyle": 0,
							"parameter_modmode": 0
						}
					},
					"id": "obj-18",
					"hint": "The engine switches between note set A and B every this many beats",
					"presentation": 1,
					"presentation_rect": [
						575,
						42,
						44,
						15
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Step",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						460,
						280,
						40,
						20
					],
					"id": "obj-19",
					"varname": "ui_6",
					"presentation": 1,
					"presentation_rect": [
						440,
						40,
						40,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Chord",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						520,
						280,
						44,
						20
					],
					"id": "obj-20",
					"varname": "ui_7",
					"presentation": 1,
					"presentation_rect": [
						530,
						40,
						44,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend stepdiv",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						460,
						330,
						117,
						22
					],
					"id": "obj-21"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend chorddiv",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						520,
						330,
						124,
						22
					],
					"id": "obj-22"
				}
			},
			{
				"box": {
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"parameter_enable": 0,
					"mode": 0,
					"text": "Swap set",
					"texton": "Swap set",
					"patching_rect": [
						600,
						300,
						80,
						18
					],
					"varname": "swap",
					"id": "obj-23",
					"hint": "Switch note set now",
					"presentation": 1,
					"presentation_rect": [
						440,
						64,
						180,
						18
					]
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "swap",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						600,
						330,
						42,
						22
					],
					"id": "obj-24"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						700,
						300,
						44,
						48
					],
					"varname": "walkrate",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "walkrate",
							"parameter_shortname": "Walk Rate",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.278
							]
						}
					},
					"id": "obj-25",
					"hint": "Speed of the random walk on the wavetable position",
					"presentation": 1,
					"presentation_rect": [
						650,
						38,
						44,
						48
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend walkrate",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						700,
						360,
						124,
						22
					],
					"id": "obj-26"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						750,
						300,
						44,
						48
					],
					"varname": "walkdepth",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "walkdepth",
							"parameter_shortname": "Walk Depth",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1
							]
						}
					},
					"id": "obj-27",
					"hint": "Depth of the random walk on the wavetable position",
					"presentation": 1,
					"presentation_rect": [
						704,
						38,
						44,
						48
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend walkdepth",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						750,
						360,
						131,
						22
					],
					"id": "obj-28"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						800,
						300,
						44,
						48
					],
					"varname": "range",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "range",
							"parameter_shortname": "Range",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 2,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1
							]
						}
					},
					"id": "obj-29",
					"hint": "Range of the four sequencers in octaves",
					"presentation": 1,
					"presentation_rect": [
						758,
						38,
						44,
						48
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend range",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						800,
						360,
						103,
						22
					],
					"id": "obj-30"
				}
			},
			{
				"box": {
					"maxclass": "v8ui",
					"filename": "ag_orbit.js",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"parameter_enable": 0,
					"patching_rect": [
						20,
						360,
						330,
						330
					],
					"textfile": {
						"filename": "ag_orbit.js",
						"flags": 0,
						"embed": 0,
						"autowatch": 1
					},
					"id": "obj-31",
					"varname": "orbit",
					"presentation": 1,
					"presentation_rect": [
						10,
						40,
						330,
						330
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "buffer~ ag_wt wavetable_basic.wav",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						900,
						160,
						243,
						22
					],
					"id": "obj-32"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route pad drone noise verb delay rings clouds plaits",
					"numinlets": 2,
					"numoutlets": 9,
					"outlettype": [
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						900,
						230,
						376,
						22
					],
					"id": "obj-33"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gen~ ag_pad",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"signal"
					],
					"patching_rect": [
						900,
						260,
						89,
						22
					],
					"id": "obj-34"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gen~ ag_drone",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"signal"
					],
					"patching_rect": [
						1000,
						260,
						103,
						22
					],
					"id": "obj-35"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gen~ ag_noise",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"signal"
					],
					"patching_rect": [
						1100,
						260,
						103,
						22
					],
					"id": "obj-36"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gen~ ag_verb",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"signal"
					],
					"patching_rect": [
						1200,
						260,
						96,
						22
					],
					"id": "obj-37"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gen~ ag_delay",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"signal"
					],
					"patching_rect": [
						1300,
						260,
						103,
						22
					],
					"id": "obj-38"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "receive~ ag_auxa_L",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						1300,
						200,
						138,
						22
					],
					"id": "obj-39"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "receive~ ag_auxa_R",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						1420,
						200,
						138,
						22
					],
					"id": "obj-40"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "receive~ ag_auxb_L",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						1540,
						200,
						138,
						22
					],
					"id": "obj-41"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "receive~ ag_auxb_R",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						1660,
						200,
						138,
						22
					],
					"id": "obj-42"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "loadbang",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1600,
						20,
						68,
						22
					],
					"id": "obj-43"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~ 0.5",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						1600,
						100,
						54,
						22
					],
					"id": "obj-44"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "vb.mi.rngs~",
					"numinlets": 8,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"signal"
					],
					"patching_rect": [
						1600,
						220,
						89,
						22
					],
					"id": "obj-45"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route strum amp",
					"numinlets": 2,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						""
					],
					"patching_rect": [
						1800,
						100,
						117,
						22
					],
					"id": "obj-46"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "1, 0 5",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1800,
						130,
						56,
						22
					],
					"id": "obj-47"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "line~",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"bang"
					],
					"patching_rect": [
						1800,
						160,
						47,
						22
					],
					"id": "obj-48"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "$1 100",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1900,
						130,
						56,
						22
					],
					"id": "obj-49"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "line~",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"bang"
					],
					"patching_rect": [
						1900,
						160,
						47,
						22
					],
					"id": "obj-50"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						1600,
						260,
						40,
						22
					],
					"id": "obj-51"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						1660,
						260,
						40,
						22
					],
					"id": "obj-52"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "polyphony 2",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2000,
						100,
						91,
						22
					],
					"id": "obj-53"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2060,
						100,
						30,
						22
					],
					"id": "obj-54"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2100,
						100,
						30,
						22
					],
					"id": "obj-55"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "vb.mi.clds~",
					"numinlets": 10,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"signal"
					],
					"patching_rect": [
						1600,
						460,
						89,
						22
					],
					"id": "obj-56"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "drywet 1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1800,
						400,
						70,
						22
					],
					"id": "obj-57"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "spread 0.8",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						400,
						84,
						22
					],
					"id": "obj-58"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "in_gain 0.5",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1980,
						400,
						91,
						22
					],
					"id": "obj-59"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route trig n1 n2 n3 n4",
					"numinlets": 2,
					"numoutlets": 6,
					"outlettype": [
						"",
						"",
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						1600,
						600,
						166,
						22
					],
					"id": "obj-60"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "1, 0 5",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1600,
						630,
						56,
						22
					],
					"id": "obj-61"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "line~",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"bang"
					],
					"patching_rect": [
						1600,
						660,
						47,
						22
					],
					"id": "obj-62"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~ 0.25",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						1600,
						820,
						61,
						22
					],
					"id": "obj-63"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "vb.mi.plts~",
					"numinlets": 8,
					"numoutlets": 3,
					"outlettype": [
						"signal",
						"signal",
						""
					],
					"patching_rect": [
						1600,
						760,
						89,
						22
					],
					"id": "obj-64"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend note",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1700,
						700,
						96,
						22
					],
					"id": "obj-65"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2200,
						600,
						30,
						22
					],
					"id": "obj-66"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "vb.mi.plts~",
					"numinlets": 8,
					"numoutlets": 3,
					"outlettype": [
						"signal",
						"signal",
						""
					],
					"patching_rect": [
						1730,
						760,
						89,
						22
					],
					"id": "obj-67"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend note",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1790,
						700,
						96,
						22
					],
					"id": "obj-68"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2230,
						600,
						30,
						22
					],
					"id": "obj-69"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "vb.mi.plts~",
					"numinlets": 8,
					"numoutlets": 3,
					"outlettype": [
						"signal",
						"signal",
						""
					],
					"patching_rect": [
						1860,
						760,
						89,
						22
					],
					"id": "obj-70"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend note",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1880,
						700,
						96,
						22
					],
					"id": "obj-71"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2260,
						600,
						30,
						22
					],
					"id": "obj-72"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "vb.mi.plts~",
					"numinlets": 8,
					"numoutlets": 3,
					"outlettype": [
						"signal",
						"signal",
						""
					],
					"patching_rect": [
						1990,
						760,
						89,
						22
					],
					"id": "obj-73"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend note",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1970,
						700,
						96,
						22
					],
					"id": "obj-74"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "1",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						2290,
						600,
						30,
						22
					],
					"id": "obj-75"
				}
			},
			{
				"box": {
					"maxclass": "live.tab",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"parameter_enable": 1,
					"num_lines_patching": 1,
					"num_lines_presentation": 1,
					"patching_rect": [
						900,
						60,
						600,
						20
					],
					"varname": "focus",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"Pad",
								"Drone",
								"Noise",
								"Rings",
								"Clouds",
								"Plaits",
								"Verb",
								"Delay"
							],
							"parameter_longname": "focus",
							"parameter_shortname": "focus",
							"parameter_type": 2,
							"parameter_mmax": 7,
							"parameter_unitstyle": 9,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"id": "obj-76",
					"hint": "Voice or effect on the Roto-Control Voice bank and in the Voice panel (Roto-Control: buttons 1-8; Launchpad: row 1)",
					"presentation": 1,
					"presentation_rect": [
						10,
						96,
						856,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "v8 ag_layout.js",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						480,
						160,
						117,
						22
					],
					"id": "obj-77"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend layout",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						480,
						130,
						110,
						22
					],
					"id": "obj-78"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend voice",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						900,
						100,
						103,
						22
					],
					"id": "obj-79"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1100,
						160,
						44,
						48
					],
					"varname": "p_pad_1",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_pad_1",
							"parameter_shortname": "Cutoff",
							"parameter_type": 0,
							"parameter_mmin": 20,
							"parameter_mmax": 12000,
							"parameter_unitstyle": 3,
							"parameter_modmode": 0,
							"parameter_exponent": 3,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								300
							]
						}
					},
					"id": "obj-80",
					"presentation": 1,
					"presentation_rect": [
						20,
						392,
						44,
						48
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend cut",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1100,
						220,
						89,
						22
					],
					"id": "obj-81"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1160,
						160,
						44,
						48
					],
					"varname": "p_pad_2",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_pad_2",
							"parameter_shortname": "Reso",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 0.95,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.25
							]
						}
					},
					"id": "obj-82",
					"presentation": 1,
					"presentation_rect": [
						84,
						392,
						44,
						48
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend res",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1160,
						220,
						89,
						22
					],
					"id": "obj-83"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1220,
						160,
						44,
						48
					],
					"varname": "p_pad_3",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_pad_3",
							"parameter_shortname": "LFO Depth",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 4,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1.5
							]
						}
					},
					"id": "obj-84",
					"presentation": 1,
					"presentation_rect": [
						148,
						392,
						44,
						48
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend lfodepth",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1220,
						220,
						124,
						22
					],
					"id": "obj-85"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1280,
						160,
						44,
						48
					],
					"varname": "p_pad_4",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_pad_4",
							"parameter_shortname": "LFO Rate",
							"parameter_type": 0,
							"parameter_mmin": 0.001,
							"parameter_mmax": 5,
							"parameter_unitstyle": 3,
							"parameter_modmode": 0,
							"parameter_exponent": 3,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.07
							]
						}
					},
					"id": "obj-86",
					"presentation": 1,
					"presentation_rect": [
						212,
						392,
						44,
						48
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend lforate",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1280,
						220,
						117,
						22
					],
					"id": "obj-87"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1340,
						160,
						44,
						48
					],
					"varname": "p_pad_5",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_pad_5",
							"parameter_shortname": "Wave",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.69
							]
						}
					},
					"id": "obj-88",
					"presentation": 1,
					"presentation_rect": [
						276,
						392,
						44,
						48
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend wave",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1340,
						220,
						96,
						22
					],
					"id": "obj-89"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1400,
						160,
						44,
						48
					],
					"varname": "p_pad_6",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_pad_6",
							"parameter_shortname": "Attack",
							"parameter_type": 0,
							"parameter_mmin": 0.01,
							"parameter_mmax": 10,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1.5
							]
						}
					},
					"id": "obj-90",
					"presentation": 1,
					"presentation_rect": [
						340,
						392,
						44,
						48
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend atk",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1400,
						220,
						89,
						22
					],
					"id": "obj-91"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1460,
						160,
						44,
						48
					],
					"varname": "p_pad_7",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_pad_7",
							"parameter_shortname": "Release",
							"parameter_type": 0,
							"parameter_mmin": 0.05,
							"parameter_mmax": 20,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								4.5
							]
						}
					},
					"id": "obj-92",
					"presentation": 1,
					"presentation_rect": [
						404,
						392,
						44,
						48
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend rel",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1460,
						220,
						89,
						22
					],
					"id": "obj-93"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1520,
						160,
						44,
						48
					],
					"varname": "p_pad_8",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_pad_8",
							"parameter_shortname": "Pan",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.35
							]
						}
					},
					"id": "obj-94",
					"presentation": 1,
					"presentation_rect": [
						468,
						392,
						44,
						48
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pan",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1520,
						220,
						89,
						22
					],
					"id": "obj-95"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1100,
						280,
						44,
						48
					],
					"varname": "p_drone_1",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_drone_1",
							"parameter_shortname": "Transpose",
							"parameter_type": 1,
							"parameter_mmin": -24,
							"parameter_mmax": 24,
							"parameter_unitstyle": 7,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"id": "obj-96",
					"presentation": 1,
					"presentation_rect": [
						20,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend dtrans",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1100,
						340,
						110,
						22
					],
					"id": "obj-97"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1160,
						280,
						44,
						48
					],
					"varname": "p_drone_2",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_drone_2",
							"parameter_shortname": "Glide",
							"parameter_type": 0,
							"parameter_mmin": 0.01,
							"parameter_mmax": 10,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.7
							]
						}
					},
					"id": "obj-98",
					"presentation": 1,
					"presentation_rect": [
						84,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend glide",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1160,
						340,
						103,
						22
					],
					"id": "obj-99"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1220,
						280,
						44,
						48
					],
					"varname": "p_drone_3",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_drone_3",
							"parameter_shortname": "Detune",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 50,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								7
							]
						}
					},
					"id": "obj-100",
					"presentation": 1,
					"presentation_rect": [
						148,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend detune",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1220,
						340,
						110,
						22
					],
					"id": "obj-101"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1280,
						280,
						44,
						48
					],
					"varname": "p_drone_4",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_drone_4",
							"parameter_shortname": "Morph",
							"parameter_type": 0,
							"parameter_mmin": 0.005,
							"parameter_mmax": 5,
							"parameter_unitstyle": 3,
							"parameter_modmode": 0,
							"parameter_exponent": 3,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.235
							]
						}
					},
					"id": "obj-102",
					"presentation": 1,
					"presentation_rect": [
						212,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend morph",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1280,
						340,
						103,
						22
					],
					"id": "obj-103"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1340,
						280,
						44,
						48
					],
					"varname": "p_drone_5",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_drone_5",
							"parameter_shortname": "Cutoff",
							"parameter_type": 0,
							"parameter_mmin": 30,
							"parameter_mmax": 8000,
							"parameter_unitstyle": 3,
							"parameter_modmode": 0,
							"parameter_exponent": 3,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								600
							]
						}
					},
					"id": "obj-104",
					"presentation": 1,
					"presentation_rect": [
						276,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend cut",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1340,
						340,
						89,
						22
					],
					"id": "obj-105"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1400,
						280,
						44,
						48
					],
					"varname": "p_drone_6",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_drone_6",
							"parameter_shortname": "Reso",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 0.95,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.3
							]
						}
					},
					"id": "obj-106",
					"presentation": 1,
					"presentation_rect": [
						340,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend res",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1400,
						340,
						89,
						22
					],
					"id": "obj-107"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1460,
						280,
						44,
						48
					],
					"varname": "p_drone_7",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_drone_7",
							"parameter_shortname": "Mix",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.5
							]
						}
					},
					"id": "obj-108",
					"presentation": 1,
					"presentation_rect": [
						404,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mix",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1460,
						340,
						89,
						22
					],
					"id": "obj-109"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1520,
						280,
						44,
						48
					],
					"varname": "p_drone_8",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_drone_8",
							"parameter_shortname": "Spread",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.6
							]
						}
					},
					"id": "obj-110",
					"presentation": 1,
					"presentation_rect": [
						468,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend spread",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1520,
						340,
						110,
						22
					],
					"id": "obj-111"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1100,
						400,
						44,
						48
					],
					"varname": "p_noise_1",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_noise_1",
							"parameter_shortname": "Density",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1
							]
						}
					},
					"id": "obj-112",
					"presentation": 1,
					"presentation_rect": [
						20,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend density",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1100,
						460,
						117,
						22
					],
					"id": "obj-113"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1160,
						400,
						44,
						48
					],
					"varname": "p_noise_2",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_noise_2",
							"parameter_shortname": "Decay",
							"parameter_type": 0,
							"parameter_mmin": 0.01,
							"parameter_mmax": 4,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.25
							]
						}
					},
					"id": "obj-114",
					"presentation": 1,
					"presentation_rect": [
						84,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend decay",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1160,
						460,
						103,
						22
					],
					"id": "obj-115"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1220,
						400,
						44,
						48
					],
					"varname": "p_noise_3",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_noise_3",
							"parameter_shortname": "Band 1",
							"parameter_type": 0,
							"parameter_mmin": 40,
							"parameter_mmax": 15000,
							"parameter_unitstyle": 3,
							"parameter_modmode": 0,
							"parameter_exponent": 3,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								300
							]
						}
					},
					"id": "obj-116",
					"presentation": 1,
					"presentation_rect": [
						148,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend f1",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1220,
						460,
						82,
						22
					],
					"id": "obj-117"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1280,
						400,
						44,
						48
					],
					"varname": "p_noise_4",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_noise_4",
							"parameter_shortname": "Band 2",
							"parameter_type": 0,
							"parameter_mmin": 40,
							"parameter_mmax": 15000,
							"parameter_unitstyle": 3,
							"parameter_modmode": 0,
							"parameter_exponent": 3,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1200
							]
						}
					},
					"id": "obj-118",
					"presentation": 1,
					"presentation_rect": [
						212,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend f2",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1280,
						460,
						82,
						22
					],
					"id": "obj-119"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1340,
						400,
						44,
						48
					],
					"varname": "p_noise_5",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_noise_5",
							"parameter_shortname": "Band 3",
							"parameter_type": 0,
							"parameter_mmin": 40,
							"parameter_mmax": 15000,
							"parameter_unitstyle": 3,
							"parameter_modmode": 0,
							"parameter_exponent": 3,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								5000
							]
						}
					},
					"id": "obj-120",
					"presentation": 1,
					"presentation_rect": [
						276,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend f3",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1340,
						460,
						82,
						22
					],
					"id": "obj-121"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1400,
						400,
						44,
						48
					],
					"varname": "p_noise_6",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_noise_6",
							"parameter_shortname": "Q",
							"parameter_type": 0,
							"parameter_mmin": 0.5,
							"parameter_mmax": 20,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_exponent": 2,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								4
							]
						}
					},
					"id": "obj-122",
					"presentation": 1,
					"presentation_rect": [
						340,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend q",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1400,
						460,
						75,
						22
					],
					"id": "obj-123"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1460,
						400,
						44,
						48
					],
					"varname": "p_noise_7",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_noise_7",
							"parameter_shortname": "Walk",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.5
							]
						}
					},
					"id": "obj-124",
					"presentation": 1,
					"presentation_rect": [
						404,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend walk",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1460,
						460,
						96,
						22
					],
					"id": "obj-125"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1520,
						400,
						44,
						48
					],
					"varname": "p_noise_8",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_noise_8",
							"parameter_shortname": "Width",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.7
							]
						}
					},
					"id": "obj-126",
					"presentation": 1,
					"presentation_rect": [
						468,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend width",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1520,
						460,
						103,
						22
					],
					"id": "obj-127"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1100,
						520,
						44,
						48
					],
					"varname": "p_rings_1",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_rings_1",
							"parameter_shortname": "Note",
							"parameter_type": 1,
							"parameter_mmin": 12,
							"parameter_mmax": 72,
							"parameter_unitstyle": 8,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								42
							]
						}
					},
					"id": "obj-128",
					"presentation": 1,
					"presentation_rect": [
						20,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend note",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1100,
						580,
						96,
						22
					],
					"id": "obj-129"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1160,
						520,
						44,
						48
					],
					"varname": "p_rings_2",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_rings_2",
							"parameter_shortname": "Model",
							"parameter_type": 2,
							"parameter_mmin": 0,
							"parameter_mmax": 5,
							"parameter_unitstyle": 9,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_enum": [
								"Modal",
								"Sympathetic",
								"String",
								"FM Voice",
								"Symp Quant",
								"String Verb"
							]
						}
					},
					"id": "obj-130",
					"presentation": 1,
					"presentation_rect": [
						84,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend model",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1160,
						580,
						103,
						22
					],
					"id": "obj-131"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1220,
						520,
						44,
						48
					],
					"varname": "p_rings_3",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_rings_3",
							"parameter_shortname": "Structure",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.5
							]
						}
					},
					"id": "obj-132",
					"presentation": 1,
					"presentation_rect": [
						148,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend r_struct",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1220,
						580,
						124,
						22
					],
					"id": "obj-133"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1280,
						520,
						44,
						48
					],
					"varname": "p_rings_4",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_rings_4",
							"parameter_shortname": "Brightness",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.633
							]
						}
					},
					"id": "obj-134",
					"presentation": 1,
					"presentation_rect": [
						212,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend r_bright",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1280,
						580,
						124,
						22
					],
					"id": "obj-135"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1340,
						520,
						44,
						48
					],
					"varname": "p_rings_5",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_rings_5",
							"parameter_shortname": "Damping",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.589
							]
						}
					},
					"id": "obj-136",
					"presentation": 1,
					"presentation_rect": [
						276,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend r_damp",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1340,
						580,
						110,
						22
					],
					"id": "obj-137"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1400,
						520,
						44,
						48
					],
					"varname": "p_rings_6",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_rings_6",
							"parameter_shortname": "Position",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.765
							]
						}
					},
					"id": "obj-138",
					"presentation": 1,
					"presentation_rect": [
						340,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend r_pos",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1400,
						580,
						103,
						22
					],
					"id": "obj-139"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1460,
						520,
						44,
						48
					],
					"varname": "p_rings_7",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_rings_7",
							"parameter_shortname": "Motion",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.3
							]
						}
					},
					"id": "obj-140",
					"presentation": 1,
					"presentation_rect": [
						404,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend r_mod",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1460,
						580,
						103,
						22
					],
					"id": "obj-141"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1520,
						520,
						44,
						48
					],
					"varname": "p_rings_8",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_rings_8",
							"parameter_shortname": "Tremolo",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.3
							]
						}
					},
					"id": "obj-142",
					"presentation": 1,
					"presentation_rect": [
						468,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend r_trem",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1520,
						580,
						110,
						22
					],
					"id": "obj-143"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1100,
						640,
						44,
						48
					],
					"varname": "p_clouds_1",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_clouds_1",
							"parameter_shortname": "Position",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.5
							]
						}
					},
					"id": "obj-144",
					"presentation": 1,
					"presentation_rect": [
						20,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend c_pos",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1100,
						700,
						103,
						22
					],
					"id": "obj-145"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1160,
						640,
						44,
						48
					],
					"varname": "p_clouds_2",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_clouds_2",
							"parameter_shortname": "Size",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.38
							]
						}
					},
					"id": "obj-146",
					"presentation": 1,
					"presentation_rect": [
						84,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend size",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1160,
						700,
						96,
						22
					],
					"id": "obj-147"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1220,
						640,
						44,
						48
					],
					"varname": "p_clouds_3",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_clouds_3",
							"parameter_shortname": "Pitch",
							"parameter_type": 1,
							"parameter_mmin": -24,
							"parameter_mmax": 24,
							"parameter_unitstyle": 7,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"id": "obj-148",
					"presentation": 1,
					"presentation_rect": [
						148,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pitch",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1220,
						700,
						103,
						22
					],
					"id": "obj-149"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1280,
						640,
						44,
						48
					],
					"varname": "p_clouds_4",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_clouds_4",
							"parameter_shortname": "Density",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.7
							]
						}
					},
					"id": "obj-150",
					"presentation": 1,
					"presentation_rect": [
						212,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend density",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1280,
						700,
						117,
						22
					],
					"id": "obj-151"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1340,
						640,
						44,
						48
					],
					"varname": "p_clouds_5",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_clouds_5",
							"parameter_shortname": "Texture",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.45
							]
						}
					},
					"id": "obj-152",
					"presentation": 1,
					"presentation_rect": [
						276,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend texture",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1340,
						700,
						117,
						22
					],
					"id": "obj-153"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1400,
						640,
						44,
						48
					],
					"varname": "p_clouds_6",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_clouds_6",
							"parameter_shortname": "Feedback",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.3
							]
						}
					},
					"id": "obj-154",
					"presentation": 1,
					"presentation_rect": [
						340,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend feedback",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1400,
						700,
						124,
						22
					],
					"id": "obj-155"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1460,
						640,
						44,
						48
					],
					"varname": "p_clouds_7",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_clouds_7",
							"parameter_shortname": "Reverb",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.3
							]
						}
					},
					"id": "obj-156",
					"presentation": 1,
					"presentation_rect": [
						404,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend reverb",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1460,
						700,
						110,
						22
					],
					"id": "obj-157"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1520,
						640,
						44,
						48
					],
					"varname": "p_clouds_8",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_clouds_8",
							"parameter_shortname": "Walk",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.5
							]
						}
					},
					"id": "obj-158",
					"presentation": 1,
					"presentation_rect": [
						468,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend c_walk",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1520,
						700,
						110,
						22
					],
					"id": "obj-159"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1100,
						760,
						44,
						48
					],
					"varname": "p_plaits_1",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_plaits_1",
							"parameter_shortname": "Model",
							"parameter_type": 2,
							"parameter_mmin": 0,
							"parameter_mmax": 23,
							"parameter_unitstyle": 9,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_enum": [
								"VA",
								"Waveshape",
								"FM",
								"Formant",
								"Harmonic",
								"Wavetable",
								"Chord",
								"Speech",
								"Swarm",
								"Noise",
								"Particle",
								"String",
								"Modal",
								"Kick",
								"Snare",
								"Hihat",
								"VA Filter",
								"Phase Dist",
								"6-op FM 1",
								"6-op FM 2",
								"6-op FM 3",
								"Terrain",
								"Strings",
								"Chiptune"
							]
						}
					},
					"id": "obj-160",
					"presentation": 1,
					"presentation_rect": [
						20,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend engine",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1100,
						820,
						110,
						22
					],
					"id": "obj-161"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1160,
						760,
						44,
						48
					],
					"varname": "p_plaits_2",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_plaits_2",
							"parameter_shortname": "Harmonics",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.5
							]
						}
					},
					"id": "obj-162",
					"presentation": 1,
					"presentation_rect": [
						84,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend harmonics",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1160,
						820,
						131,
						22
					],
					"id": "obj-163"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1220,
						760,
						44,
						48
					],
					"varname": "p_plaits_3",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_plaits_3",
							"parameter_shortname": "Timbre",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.464
							]
						}
					},
					"id": "obj-164",
					"presentation": 1,
					"presentation_rect": [
						148,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend timbre",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1220,
						820,
						110,
						22
					],
					"id": "obj-165"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1280,
						760,
						44,
						48
					],
					"varname": "p_plaits_4",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_plaits_4",
							"parameter_shortname": "Morph",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.708
							]
						}
					},
					"id": "obj-166",
					"presentation": 1,
					"presentation_rect": [
						212,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend p_morph",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1280,
						820,
						117,
						22
					],
					"id": "obj-167"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1340,
						760,
						44,
						48
					],
					"varname": "p_plaits_5",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_plaits_5",
							"parameter_shortname": "Decay",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.5
							]
						}
					},
					"id": "obj-168",
					"presentation": 1,
					"presentation_rect": [
						276,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend decay",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1340,
						820,
						103,
						22
					],
					"id": "obj-169"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1400,
						760,
						44,
						48
					],
					"varname": "p_plaits_6",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_plaits_6",
							"parameter_shortname": "Colour",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.5
							]
						}
					},
					"id": "obj-170",
					"presentation": 1,
					"presentation_rect": [
						340,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend lpg_colour",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1400,
						820,
						138,
						22
					],
					"id": "obj-171"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1460,
						760,
						44,
						48
					],
					"varname": "p_plaits_7",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_plaits_7",
							"parameter_shortname": "Octave",
							"parameter_type": 1,
							"parameter_mmin": -2,
							"parameter_mmax": 2,
							"parameter_unitstyle": 0,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								-1
							]
						}
					},
					"id": "obj-172",
					"presentation": 1,
					"presentation_rect": [
						404,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend p_oct",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1460,
						820,
						103,
						22
					],
					"id": "obj-173"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1520,
						760,
						44,
						48
					],
					"varname": "p_plaits_8",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_plaits_8",
							"parameter_shortname": "Bias",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.5
							]
						}
					},
					"id": "obj-174",
					"presentation": 1,
					"presentation_rect": [
						468,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend p_bias",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1520,
						820,
						110,
						22
					],
					"id": "obj-175"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1100,
						880,
						44,
						48
					],
					"varname": "p_verb_1",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_verb_1",
							"parameter_shortname": "Size",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.7
							]
						}
					},
					"id": "obj-176",
					"presentation": 1,
					"presentation_rect": [
						20,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend size",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1100,
						940,
						96,
						22
					],
					"id": "obj-177"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1160,
						880,
						44,
						48
					],
					"varname": "p_verb_2",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_verb_2",
							"parameter_shortname": "Decay",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 0.99,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.6
							]
						}
					},
					"id": "obj-178",
					"presentation": 1,
					"presentation_rect": [
						84,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend decay",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1160,
						940,
						103,
						22
					],
					"id": "obj-179"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1220,
						880,
						44,
						48
					],
					"varname": "p_verb_3",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_verb_3",
							"parameter_shortname": "Predelay",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 250,
							"parameter_unitstyle": 2,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								20
							]
						}
					},
					"id": "obj-180",
					"presentation": 1,
					"presentation_rect": [
						148,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend predelay",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1220,
						940,
						124,
						22
					],
					"id": "obj-181"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1280,
						880,
						44,
						48
					],
					"varname": "p_verb_4",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_verb_4",
							"parameter_shortname": "Damping",
							"parameter_type": 0,
							"parameter_mmin": 500,
							"parameter_mmax": 16000,
							"parameter_unitstyle": 3,
							"parameter_modmode": 0,
							"parameter_exponent": 3,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								5000
							]
						}
					},
					"id": "obj-182",
					"presentation": 1,
					"presentation_rect": [
						212,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend damp",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1280,
						940,
						96,
						22
					],
					"id": "obj-183"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1340,
						880,
						44,
						48
					],
					"varname": "p_verb_5",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_verb_5",
							"parameter_shortname": "Tone",
							"parameter_type": 0,
							"parameter_mmin": 500,
							"parameter_mmax": 18000,
							"parameter_unitstyle": 3,
							"parameter_modmode": 0,
							"parameter_exponent": 3,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								9000
							]
						}
					},
					"id": "obj-184",
					"presentation": 1,
					"presentation_rect": [
						276,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend bandwidth",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1340,
						940,
						131,
						22
					],
					"id": "obj-185"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1400,
						880,
						44,
						48
					],
					"varname": "p_verb_6",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_verb_6",
							"parameter_shortname": "Diffusion",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.7
							]
						}
					},
					"id": "obj-186",
					"presentation": 1,
					"presentation_rect": [
						340,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend diffusion",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1400,
						940,
						131,
						22
					],
					"id": "obj-187"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1460,
						880,
						44,
						48
					],
					"varname": "p_verb_7",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_verb_7",
							"parameter_shortname": "Mod",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.5
							]
						}
					},
					"id": "obj-188",
					"presentation": 1,
					"presentation_rect": [
						404,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend moddepth",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1460,
						940,
						124,
						22
					],
					"id": "obj-189"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1520,
						880,
						44,
						48
					],
					"varname": "p_verb_8",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_verb_8",
							"parameter_shortname": "Width",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								1
							]
						}
					},
					"id": "obj-190",
					"presentation": 1,
					"presentation_rect": [
						468,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend width",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1520,
						940,
						103,
						22
					],
					"id": "obj-191"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1100,
						1000,
						44,
						48
					],
					"varname": "p_delay_1",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_delay_1",
							"parameter_shortname": "Time",
							"parameter_type": 2,
							"parameter_mmin": 0,
							"parameter_mmax": 6,
							"parameter_unitstyle": 9,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								3
							],
							"parameter_enum": [
								"1/16",
								"1/8",
								"1/8 dot",
								"1/4",
								"1/4 dot",
								"1/2",
								"1 bar"
							]
						}
					},
					"id": "obj-192",
					"presentation": 1,
					"presentation_rect": [
						20,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend time",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1100,
						1060,
						96,
						22
					],
					"id": "obj-193"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1160,
						1000,
						44,
						48
					],
					"varname": "p_delay_2",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_delay_2",
							"parameter_shortname": "Feedback",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 0.95,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.45
							]
						}
					},
					"id": "obj-194",
					"presentation": 1,
					"presentation_rect": [
						84,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend feedback",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1160,
						1060,
						124,
						22
					],
					"id": "obj-195"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1220,
						1000,
						44,
						48
					],
					"varname": "p_delay_3",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_delay_3",
							"parameter_shortname": "Tone",
							"parameter_type": 0,
							"parameter_mmin": 300,
							"parameter_mmax": 16000,
							"parameter_unitstyle": 3,
							"parameter_modmode": 0,
							"parameter_exponent": 3,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								4000
							]
						}
					},
					"id": "obj-196",
					"presentation": 1,
					"presentation_rect": [
						148,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend tone",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1220,
						1060,
						96,
						22
					],
					"id": "obj-197"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1280,
						1000,
						44,
						48
					],
					"varname": "p_delay_4",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_delay_4",
							"parameter_shortname": "Low Cut",
							"parameter_type": 0,
							"parameter_mmin": 20,
							"parameter_mmax": 2000,
							"parameter_unitstyle": 3,
							"parameter_modmode": 0,
							"parameter_exponent": 3,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								150
							]
						}
					},
					"id": "obj-198",
					"presentation": 1,
					"presentation_rect": [
						212,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend lowcut",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1280,
						1060,
						110,
						22
					],
					"id": "obj-199"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1340,
						1000,
						44,
						48
					],
					"varname": "p_delay_5",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_delay_5",
							"parameter_shortname": "Ping-Pong",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.7
							]
						}
					},
					"id": "obj-200",
					"presentation": 1,
					"presentation_rect": [
						276,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend pingpong",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1340,
						1060,
						124,
						22
					],
					"id": "obj-201"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1400,
						1000,
						44,
						48
					],
					"varname": "p_delay_6",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_delay_6",
							"parameter_shortname": "Offset",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"id": "obj-202",
					"presentation": 1,
					"presentation_rect": [
						340,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend offset",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1400,
						1060,
						110,
						22
					],
					"id": "obj-203"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1460,
						1000,
						44,
						48
					],
					"varname": "p_delay_7",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_delay_7",
							"parameter_shortname": "Wow",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.2
							]
						}
					},
					"id": "obj-204",
					"presentation": 1,
					"presentation_rect": [
						404,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend wow",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1460,
						1060,
						89,
						22
					],
					"id": "obj-205"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1520,
						1000,
						44,
						48
					],
					"varname": "p_delay_8",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "p_delay_8",
							"parameter_shortname": "Drive",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.3
							]
						}
					},
					"id": "obj-206",
					"presentation": 1,
					"presentation_rect": [
						468,
						392,
						44,
						48
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend drive",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1520,
						1060,
						103,
						22
					],
					"id": "obj-207"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "v8 ag_mix.js",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20,
						760,
						96,
						22
					],
					"id": "obj-208"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "route 0 1 2 3 4 5 6 7",
					"numinlets": 2,
					"numoutlets": 9,
					"outlettype": [
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						"",
						""
					],
					"patching_rect": [
						20,
						790,
						159,
						22
					],
					"id": "obj-209"
				}
			},
			{
				"box": {
					"maxclass": "panel",
					"numinlets": 1,
					"numoutlets": 0,
					"background": 1,
					"border": 0,
					"rounded": 8,
					"bgcolor": [
						0.19,
						0.19,
						0.2,
						1
					],
					"patching_rect": [
						20,
						1220,
						100,
						100
					],
					"id": "obj-210",
					"varname": "ui_8",
					"presentation": 1,
					"presentation_rect": [
						10,
						120,
						100,
						254
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Pad",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20,
						1340,
						66,
						20
					],
					"textcolor": [
						0.6,
						0.6,
						0.6,
						1
					],
					"id": "obj-211",
					"varname": "ui_9",
					"presentation": 1,
					"presentation_rect": [
						350,
						244,
						66,
						18
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "live.gain~",
					"numinlets": 2,
					"numoutlets": 5,
					"outlettype": [
						"signal",
						"signal",
						"",
						"float",
						"list"
					],
					"channels": 2,
					"orientation": 0,
					"showname": 0,
					"shownumber": 1,
					"parameter_enable": 1,
					"patching_rect": [
						20,
						820,
						44,
						140
					],
					"varname": "vol_pad",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "vol_pad",
							"parameter_shortname": "Pad",
							"parameter_type": 0,
							"parameter_mmin": -70,
							"parameter_mmax": 6,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								-6
							],
							"parameter_unitstyle": 4,
							"parameter_modmode": 0
						}
					},
					"id": "obj-212",
					"hint": "Pad volume (Roto-Control Mixer bank, knob 1)",
					"presentation": 1,
					"presentation_rect": [
						38,
						176,
						44,
						160
					]
				}
			},
			{
				"box": {
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"parameter_enable": 1,
					"mode": 1,
					"text": "M",
					"texton": "M",
					"patching_rect": [
						20,
						970,
						30,
						18
					],
					"varname": "mute_pad",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"val1",
								"val2"
							],
							"parameter_longname": "mute_pad",
							"parameter_shortname": "mute_pad",
							"parameter_type": 2,
							"parameter_mmax": 1,
							"parameter_modmode": 0
						}
					},
					"activebgoncolor": [
						0.85,
						0.3,
						0.2,
						1
					],
					"id": "obj-213",
					"hint": "Mute (Launchpad: row 6)",
					"presentation": 1,
					"presentation_rect": [
						18,
						346,
						40,
						18
					]
				}
			},
			{
				"box": {
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"parameter_enable": 1,
					"mode": 1,
					"text": "S",
					"texton": "S",
					"patching_rect": [
						54,
						970,
						30,
						18
					],
					"varname": "solo_pad",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"val1",
								"val2"
							],
							"parameter_longname": "solo_pad",
							"parameter_shortname": "solo_pad",
							"parameter_type": 2,
							"parameter_mmax": 1,
							"parameter_modmode": 0
						}
					},
					"activebgoncolor": [
						0.9,
						0.66,
						0.14,
						1
					],
					"id": "obj-214",
					"hint": "Solo (Launchpad: row 7)",
					"presentation": 1,
					"presentation_rect": [
						62,
						346,
						40,
						18
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mute 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20,
						1000,
						110,
						22
					],
					"id": "obj-215"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend solo 0",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						90,
						1000,
						110,
						22
					],
					"id": "obj-216"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "$1 20",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20,
						1040,
						49,
						22
					],
					"id": "obj-217"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "line~",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"bang"
					],
					"patching_rect": [
						20,
						1070,
						47,
						22
					],
					"id": "obj-218"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						20,
						1110,
						40,
						22
					],
					"id": "obj-219"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						70,
						1110,
						40,
						22
					],
					"id": "obj-220"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send~ ag_bus_L",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						20,
						1150,
						110,
						22
					],
					"id": "obj-221"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send~ ag_bus_R",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						70,
						1180,
						110,
						22
					],
					"id": "obj-222"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						20,
						760,
						44,
						48
					],
					"varname": "sa_pad",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "sa_pad",
							"parameter_shortname": "Send A",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.2
							]
						}
					},
					"id": "obj-223",
					"hint": "Send A to Verb (Roto-Control Sends bank)",
					"presentation": 1,
					"presentation_rect": [
						14,
						124,
						44,
						48
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						20,
						1210,
						40,
						22
					],
					"id": "obj-224"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						50,
						1210,
						40,
						22
					],
					"id": "obj-225"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send~ ag_auxa_L",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						20,
						1240,
						117,
						22
					],
					"id": "obj-226"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send~ ag_auxa_R",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						20,
						1270,
						117,
						22
					],
					"id": "obj-227"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						70,
						760,
						44,
						48
					],
					"varname": "sb_pad",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "sb_pad",
							"parameter_shortname": "Send B",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"id": "obj-228",
					"hint": "Send B to Delay",
					"presentation": 1,
					"presentation_rect": [
						62,
						124,
						44,
						48
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						80,
						1210,
						40,
						22
					],
					"id": "obj-229"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						110,
						1210,
						40,
						22
					],
					"id": "obj-230"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send~ ag_auxb_L",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						80,
						1240,
						117,
						22
					],
					"id": "obj-231"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send~ ag_auxb_R",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						80,
						1270,
						117,
						22
					],
					"id": "obj-232"
				}
			},
			{
				"box": {
					"maxclass": "panel",
					"numinlets": 1,
					"numoutlets": 0,
					"background": 1,
					"border": 0,
					"rounded": 8,
					"bgcolor": [
						0.19,
						0.19,
						0.2,
						1
					],
					"patching_rect": [
						170,
						1220,
						100,
						100
					],
					"id": "obj-233",
					"varname": "ui_10",
					"presentation": 1,
					"presentation_rect": [
						118,
						120,
						100,
						254
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Drone",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						170,
						1340,
						66,
						20
					],
					"textcolor": [
						0.6,
						0.6,
						0.6,
						1
					],
					"id": "obj-234",
					"varname": "ui_11",
					"presentation": 1,
					"presentation_rect": [
						420,
						244,
						66,
						18
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "live.gain~",
					"numinlets": 2,
					"numoutlets": 5,
					"outlettype": [
						"signal",
						"signal",
						"",
						"float",
						"list"
					],
					"channels": 2,
					"orientation": 0,
					"showname": 0,
					"shownumber": 1,
					"parameter_enable": 1,
					"patching_rect": [
						170,
						820,
						44,
						140
					],
					"varname": "vol_drone",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "vol_drone",
							"parameter_shortname": "Drone",
							"parameter_type": 0,
							"parameter_mmin": -70,
							"parameter_mmax": 6,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								-6
							],
							"parameter_unitstyle": 4,
							"parameter_modmode": 0
						}
					},
					"id": "obj-235",
					"hint": "Drone volume (Roto-Control Mixer bank, knob 2)",
					"presentation": 1,
					"presentation_rect": [
						146,
						176,
						44,
						160
					]
				}
			},
			{
				"box": {
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"parameter_enable": 1,
					"mode": 1,
					"text": "M",
					"texton": "M",
					"patching_rect": [
						170,
						970,
						30,
						18
					],
					"varname": "mute_drone",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"val1",
								"val2"
							],
							"parameter_longname": "mute_drone",
							"parameter_shortname": "mute_drone",
							"parameter_type": 2,
							"parameter_mmax": 1,
							"parameter_modmode": 0
						}
					},
					"activebgoncolor": [
						0.85,
						0.3,
						0.2,
						1
					],
					"id": "obj-236",
					"hint": "Mute (Launchpad: row 6)",
					"presentation": 1,
					"presentation_rect": [
						126,
						346,
						40,
						18
					]
				}
			},
			{
				"box": {
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"parameter_enable": 1,
					"mode": 1,
					"text": "S",
					"texton": "S",
					"patching_rect": [
						204,
						970,
						30,
						18
					],
					"varname": "solo_drone",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"val1",
								"val2"
							],
							"parameter_longname": "solo_drone",
							"parameter_shortname": "solo_drone",
							"parameter_type": 2,
							"parameter_mmax": 1,
							"parameter_modmode": 0
						}
					},
					"activebgoncolor": [
						0.9,
						0.66,
						0.14,
						1
					],
					"id": "obj-237",
					"hint": "Solo (Launchpad: row 7)",
					"presentation": 1,
					"presentation_rect": [
						170,
						346,
						40,
						18
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mute 1",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						170,
						1000,
						110,
						22
					],
					"id": "obj-238"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend solo 1",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						240,
						1000,
						110,
						22
					],
					"id": "obj-239"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "$1 20",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						170,
						1040,
						49,
						22
					],
					"id": "obj-240"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "line~",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"bang"
					],
					"patching_rect": [
						170,
						1070,
						47,
						22
					],
					"id": "obj-241"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						170,
						1110,
						40,
						22
					],
					"id": "obj-242"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						220,
						1110,
						40,
						22
					],
					"id": "obj-243"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send~ ag_bus_L",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						170,
						1150,
						110,
						22
					],
					"id": "obj-244"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send~ ag_bus_R",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						220,
						1180,
						110,
						22
					],
					"id": "obj-245"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						170,
						760,
						44,
						48
					],
					"varname": "sa_drone",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "sa_drone",
							"parameter_shortname": "Send A",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"id": "obj-246",
					"hint": "Send A to Verb (Roto-Control Sends bank)",
					"presentation": 1,
					"presentation_rect": [
						122,
						124,
						44,
						48
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						170,
						1210,
						40,
						22
					],
					"id": "obj-247"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						200,
						1210,
						40,
						22
					],
					"id": "obj-248"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send~ ag_auxa_L",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						170,
						1240,
						117,
						22
					],
					"id": "obj-249"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send~ ag_auxa_R",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						170,
						1270,
						117,
						22
					],
					"id": "obj-250"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						220,
						760,
						44,
						48
					],
					"varname": "sb_drone",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "sb_drone",
							"parameter_shortname": "Send B",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"id": "obj-251",
					"hint": "Send B to Delay",
					"presentation": 1,
					"presentation_rect": [
						170,
						124,
						44,
						48
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						230,
						1210,
						40,
						22
					],
					"id": "obj-252"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						260,
						1210,
						40,
						22
					],
					"id": "obj-253"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send~ ag_auxb_L",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						230,
						1240,
						117,
						22
					],
					"id": "obj-254"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send~ ag_auxb_R",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						230,
						1270,
						117,
						22
					],
					"id": "obj-255"
				}
			},
			{
				"box": {
					"maxclass": "panel",
					"numinlets": 1,
					"numoutlets": 0,
					"background": 1,
					"border": 0,
					"rounded": 8,
					"bgcolor": [
						0.19,
						0.19,
						0.2,
						1
					],
					"patching_rect": [
						320,
						1220,
						100,
						100
					],
					"id": "obj-256",
					"varname": "ui_12",
					"presentation": 1,
					"presentation_rect": [
						226,
						120,
						100,
						254
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Noise",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						320,
						1340,
						66,
						20
					],
					"textcolor": [
						0.6,
						0.6,
						0.6,
						1
					],
					"id": "obj-257",
					"varname": "ui_13",
					"presentation": 1,
					"presentation_rect": [
						490,
						244,
						66,
						18
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "live.gain~",
					"numinlets": 2,
					"numoutlets": 5,
					"outlettype": [
						"signal",
						"signal",
						"",
						"float",
						"list"
					],
					"channels": 2,
					"orientation": 0,
					"showname": 0,
					"shownumber": 1,
					"parameter_enable": 1,
					"patching_rect": [
						320,
						820,
						44,
						140
					],
					"varname": "vol_noise",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "vol_noise",
							"parameter_shortname": "Noise",
							"parameter_type": 0,
							"parameter_mmin": -70,
							"parameter_mmax": 6,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								-6
							],
							"parameter_unitstyle": 4,
							"parameter_modmode": 0
						}
					},
					"id": "obj-258",
					"hint": "Noise volume (Roto-Control Mixer bank, knob 3)",
					"presentation": 1,
					"presentation_rect": [
						254,
						176,
						44,
						160
					]
				}
			},
			{
				"box": {
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"parameter_enable": 1,
					"mode": 1,
					"text": "M",
					"texton": "M",
					"patching_rect": [
						320,
						970,
						30,
						18
					],
					"varname": "mute_noise",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"val1",
								"val2"
							],
							"parameter_longname": "mute_noise",
							"parameter_shortname": "mute_noise",
							"parameter_type": 2,
							"parameter_mmax": 1,
							"parameter_modmode": 0
						}
					},
					"activebgoncolor": [
						0.85,
						0.3,
						0.2,
						1
					],
					"id": "obj-259",
					"hint": "Mute (Launchpad: row 6)",
					"presentation": 1,
					"presentation_rect": [
						234,
						346,
						40,
						18
					]
				}
			},
			{
				"box": {
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"parameter_enable": 1,
					"mode": 1,
					"text": "S",
					"texton": "S",
					"patching_rect": [
						354,
						970,
						30,
						18
					],
					"varname": "solo_noise",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"val1",
								"val2"
							],
							"parameter_longname": "solo_noise",
							"parameter_shortname": "solo_noise",
							"parameter_type": 2,
							"parameter_mmax": 1,
							"parameter_modmode": 0
						}
					},
					"activebgoncolor": [
						0.9,
						0.66,
						0.14,
						1
					],
					"id": "obj-260",
					"hint": "Solo (Launchpad: row 7)",
					"presentation": 1,
					"presentation_rect": [
						278,
						346,
						40,
						18
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mute 2",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						320,
						1000,
						110,
						22
					],
					"id": "obj-261"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend solo 2",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						390,
						1000,
						110,
						22
					],
					"id": "obj-262"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "$1 20",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						320,
						1040,
						49,
						22
					],
					"id": "obj-263"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "line~",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"bang"
					],
					"patching_rect": [
						320,
						1070,
						47,
						22
					],
					"id": "obj-264"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						320,
						1110,
						40,
						22
					],
					"id": "obj-265"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						370,
						1110,
						40,
						22
					],
					"id": "obj-266"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send~ ag_bus_L",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						320,
						1150,
						110,
						22
					],
					"id": "obj-267"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send~ ag_bus_R",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						370,
						1180,
						110,
						22
					],
					"id": "obj-268"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						320,
						760,
						44,
						48
					],
					"varname": "sa_noise",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "sa_noise",
							"parameter_shortname": "Send A",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"id": "obj-269",
					"hint": "Send A to Verb (Roto-Control Sends bank)",
					"presentation": 1,
					"presentation_rect": [
						230,
						124,
						44,
						48
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						320,
						1210,
						40,
						22
					],
					"id": "obj-270"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						350,
						1210,
						40,
						22
					],
					"id": "obj-271"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send~ ag_auxa_L",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						320,
						1240,
						117,
						22
					],
					"id": "obj-272"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send~ ag_auxa_R",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						320,
						1270,
						117,
						22
					],
					"id": "obj-273"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						370,
						760,
						44,
						48
					],
					"varname": "sb_noise",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "sb_noise",
							"parameter_shortname": "Send B",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.15
							]
						}
					},
					"id": "obj-274",
					"hint": "Send B to Delay",
					"presentation": 1,
					"presentation_rect": [
						278,
						124,
						44,
						48
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						380,
						1210,
						40,
						22
					],
					"id": "obj-275"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						410,
						1210,
						40,
						22
					],
					"id": "obj-276"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send~ ag_auxb_L",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						380,
						1240,
						117,
						22
					],
					"id": "obj-277"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send~ ag_auxb_R",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						380,
						1270,
						117,
						22
					],
					"id": "obj-278"
				}
			},
			{
				"box": {
					"maxclass": "panel",
					"numinlets": 1,
					"numoutlets": 0,
					"background": 1,
					"border": 0,
					"rounded": 8,
					"bgcolor": [
						0.19,
						0.19,
						0.2,
						1
					],
					"patching_rect": [
						470,
						1220,
						100,
						100
					],
					"id": "obj-279",
					"varname": "ui_14",
					"presentation": 1,
					"presentation_rect": [
						334,
						120,
						100,
						254
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Rings",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						470,
						1340,
						66,
						20
					],
					"textcolor": [
						0.6,
						0.6,
						0.6,
						1
					],
					"id": "obj-280",
					"varname": "ui_15",
					"presentation": 1,
					"presentation_rect": [
						560,
						244,
						66,
						18
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "live.gain~",
					"numinlets": 2,
					"numoutlets": 5,
					"outlettype": [
						"signal",
						"signal",
						"",
						"float",
						"list"
					],
					"channels": 2,
					"orientation": 0,
					"showname": 0,
					"shownumber": 1,
					"parameter_enable": 1,
					"patching_rect": [
						470,
						820,
						44,
						140
					],
					"varname": "vol_rings",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "vol_rings",
							"parameter_shortname": "Rings",
							"parameter_type": 0,
							"parameter_mmin": -70,
							"parameter_mmax": 6,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								-6
							],
							"parameter_unitstyle": 4,
							"parameter_modmode": 0
						}
					},
					"id": "obj-281",
					"hint": "Rings volume (Roto-Control Mixer bank, knob 4)",
					"presentation": 1,
					"presentation_rect": [
						362,
						176,
						44,
						160
					]
				}
			},
			{
				"box": {
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"parameter_enable": 1,
					"mode": 1,
					"text": "M",
					"texton": "M",
					"patching_rect": [
						470,
						970,
						30,
						18
					],
					"varname": "mute_rings",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"val1",
								"val2"
							],
							"parameter_longname": "mute_rings",
							"parameter_shortname": "mute_rings",
							"parameter_type": 2,
							"parameter_mmax": 1,
							"parameter_modmode": 0
						}
					},
					"activebgoncolor": [
						0.85,
						0.3,
						0.2,
						1
					],
					"id": "obj-282",
					"hint": "Mute (Launchpad: row 6)",
					"presentation": 1,
					"presentation_rect": [
						342,
						346,
						40,
						18
					]
				}
			},
			{
				"box": {
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"parameter_enable": 1,
					"mode": 1,
					"text": "S",
					"texton": "S",
					"patching_rect": [
						504,
						970,
						30,
						18
					],
					"varname": "solo_rings",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"val1",
								"val2"
							],
							"parameter_longname": "solo_rings",
							"parameter_shortname": "solo_rings",
							"parameter_type": 2,
							"parameter_mmax": 1,
							"parameter_modmode": 0
						}
					},
					"activebgoncolor": [
						0.9,
						0.66,
						0.14,
						1
					],
					"id": "obj-283",
					"hint": "Solo (Launchpad: row 7)",
					"presentation": 1,
					"presentation_rect": [
						386,
						346,
						40,
						18
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mute 3",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						470,
						1000,
						110,
						22
					],
					"id": "obj-284"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend solo 3",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						540,
						1000,
						110,
						22
					],
					"id": "obj-285"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "$1 20",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						470,
						1040,
						49,
						22
					],
					"id": "obj-286"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "line~",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"bang"
					],
					"patching_rect": [
						470,
						1070,
						47,
						22
					],
					"id": "obj-287"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						470,
						1110,
						40,
						22
					],
					"id": "obj-288"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						520,
						1110,
						40,
						22
					],
					"id": "obj-289"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send~ ag_bus_L",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						470,
						1150,
						110,
						22
					],
					"id": "obj-290"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send~ ag_bus_R",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						520,
						1180,
						110,
						22
					],
					"id": "obj-291"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						470,
						760,
						44,
						48
					],
					"varname": "sa_rings",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "sa_rings",
							"parameter_shortname": "Send A",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.35
							]
						}
					},
					"id": "obj-292",
					"hint": "Send A to Verb (Roto-Control Sends bank)",
					"presentation": 1,
					"presentation_rect": [
						338,
						124,
						44,
						48
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						470,
						1210,
						40,
						22
					],
					"id": "obj-293"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						500,
						1210,
						40,
						22
					],
					"id": "obj-294"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send~ ag_auxa_L",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						470,
						1240,
						117,
						22
					],
					"id": "obj-295"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send~ ag_auxa_R",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						470,
						1270,
						117,
						22
					],
					"id": "obj-296"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						520,
						760,
						44,
						48
					],
					"varname": "sb_rings",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "sb_rings",
							"parameter_shortname": "Send B",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"id": "obj-297",
					"hint": "Send B to Delay",
					"presentation": 1,
					"presentation_rect": [
						386,
						124,
						44,
						48
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						530,
						1210,
						40,
						22
					],
					"id": "obj-298"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						560,
						1210,
						40,
						22
					],
					"id": "obj-299"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send~ ag_auxb_L",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						530,
						1240,
						117,
						22
					],
					"id": "obj-300"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send~ ag_auxb_R",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						530,
						1270,
						117,
						22
					],
					"id": "obj-301"
				}
			},
			{
				"box": {
					"maxclass": "panel",
					"numinlets": 1,
					"numoutlets": 0,
					"background": 1,
					"border": 0,
					"rounded": 8,
					"bgcolor": [
						0.19,
						0.19,
						0.2,
						1
					],
					"patching_rect": [
						620,
						1220,
						100,
						100
					],
					"id": "obj-302",
					"varname": "ui_16",
					"presentation": 1,
					"presentation_rect": [
						442,
						120,
						100,
						254
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Clouds",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						620,
						1340,
						66,
						20
					],
					"textcolor": [
						0.6,
						0.6,
						0.6,
						1
					],
					"id": "obj-303",
					"varname": "ui_17",
					"presentation": 1,
					"presentation_rect": [
						630,
						244,
						66,
						18
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "live.gain~",
					"numinlets": 2,
					"numoutlets": 5,
					"outlettype": [
						"signal",
						"signal",
						"",
						"float",
						"list"
					],
					"channels": 2,
					"orientation": 0,
					"showname": 0,
					"shownumber": 1,
					"parameter_enable": 1,
					"patching_rect": [
						620,
						820,
						44,
						140
					],
					"varname": "vol_clouds",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "vol_clouds",
							"parameter_shortname": "Clouds",
							"parameter_type": 0,
							"parameter_mmin": -70,
							"parameter_mmax": 6,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								-6
							],
							"parameter_unitstyle": 4,
							"parameter_modmode": 0
						}
					},
					"id": "obj-304",
					"hint": "Clouds volume (Roto-Control Mixer bank, knob 5)",
					"presentation": 1,
					"presentation_rect": [
						470,
						176,
						44,
						160
					]
				}
			},
			{
				"box": {
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"parameter_enable": 1,
					"mode": 1,
					"text": "M",
					"texton": "M",
					"patching_rect": [
						620,
						970,
						30,
						18
					],
					"varname": "mute_clouds",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"val1",
								"val2"
							],
							"parameter_longname": "mute_clouds",
							"parameter_shortname": "mute_clouds",
							"parameter_type": 2,
							"parameter_mmax": 1,
							"parameter_modmode": 0
						}
					},
					"activebgoncolor": [
						0.85,
						0.3,
						0.2,
						1
					],
					"id": "obj-305",
					"hint": "Mute (Launchpad: row 6)",
					"presentation": 1,
					"presentation_rect": [
						450,
						346,
						40,
						18
					]
				}
			},
			{
				"box": {
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"parameter_enable": 1,
					"mode": 1,
					"text": "S",
					"texton": "S",
					"patching_rect": [
						654,
						970,
						30,
						18
					],
					"varname": "solo_clouds",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"val1",
								"val2"
							],
							"parameter_longname": "solo_clouds",
							"parameter_shortname": "solo_clouds",
							"parameter_type": 2,
							"parameter_mmax": 1,
							"parameter_modmode": 0
						}
					},
					"activebgoncolor": [
						0.9,
						0.66,
						0.14,
						1
					],
					"id": "obj-306",
					"hint": "Solo (Launchpad: row 7)",
					"presentation": 1,
					"presentation_rect": [
						494,
						346,
						40,
						18
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mute 4",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						620,
						1000,
						110,
						22
					],
					"id": "obj-307"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend solo 4",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						690,
						1000,
						110,
						22
					],
					"id": "obj-308"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "$1 20",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						620,
						1040,
						49,
						22
					],
					"id": "obj-309"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "line~",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"bang"
					],
					"patching_rect": [
						620,
						1070,
						47,
						22
					],
					"id": "obj-310"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						620,
						1110,
						40,
						22
					],
					"id": "obj-311"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						670,
						1110,
						40,
						22
					],
					"id": "obj-312"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send~ ag_bus_L",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						620,
						1150,
						110,
						22
					],
					"id": "obj-313"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send~ ag_bus_R",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						670,
						1180,
						110,
						22
					],
					"id": "obj-314"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						620,
						760,
						44,
						48
					],
					"varname": "sa_clouds",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "sa_clouds",
							"parameter_shortname": "Send A",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.35
							]
						}
					},
					"id": "obj-315",
					"hint": "Send A to Verb (Roto-Control Sends bank)",
					"presentation": 1,
					"presentation_rect": [
						446,
						124,
						44,
						48
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						620,
						1210,
						40,
						22
					],
					"id": "obj-316"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						650,
						1210,
						40,
						22
					],
					"id": "obj-317"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send~ ag_auxa_L",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						620,
						1240,
						117,
						22
					],
					"id": "obj-318"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send~ ag_auxa_R",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						620,
						1270,
						117,
						22
					],
					"id": "obj-319"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						670,
						760,
						44,
						48
					],
					"varname": "sb_clouds",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "sb_clouds",
							"parameter_shortname": "Send B",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"id": "obj-320",
					"hint": "Send B to Delay",
					"presentation": 1,
					"presentation_rect": [
						494,
						124,
						44,
						48
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						680,
						1210,
						40,
						22
					],
					"id": "obj-321"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						710,
						1210,
						40,
						22
					],
					"id": "obj-322"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send~ ag_auxb_L",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						680,
						1240,
						117,
						22
					],
					"id": "obj-323"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send~ ag_auxb_R",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						680,
						1270,
						117,
						22
					],
					"id": "obj-324"
				}
			},
			{
				"box": {
					"maxclass": "panel",
					"numinlets": 1,
					"numoutlets": 0,
					"background": 1,
					"border": 0,
					"rounded": 8,
					"bgcolor": [
						0.19,
						0.19,
						0.2,
						1
					],
					"patching_rect": [
						770,
						1220,
						100,
						100
					],
					"id": "obj-325",
					"varname": "ui_18",
					"presentation": 1,
					"presentation_rect": [
						550,
						120,
						100,
						254
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Plaits",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						770,
						1340,
						66,
						20
					],
					"textcolor": [
						0.6,
						0.6,
						0.6,
						1
					],
					"id": "obj-326",
					"varname": "ui_19",
					"presentation": 1,
					"presentation_rect": [
						700,
						244,
						66,
						18
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "live.gain~",
					"numinlets": 2,
					"numoutlets": 5,
					"outlettype": [
						"signal",
						"signal",
						"",
						"float",
						"list"
					],
					"channels": 2,
					"orientation": 0,
					"showname": 0,
					"shownumber": 1,
					"parameter_enable": 1,
					"patching_rect": [
						770,
						820,
						44,
						140
					],
					"varname": "vol_plaits",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "vol_plaits",
							"parameter_shortname": "Plaits",
							"parameter_type": 0,
							"parameter_mmin": -70,
							"parameter_mmax": 6,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								-6
							],
							"parameter_unitstyle": 4,
							"parameter_modmode": 0
						}
					},
					"id": "obj-327",
					"hint": "Plaits volume (Roto-Control Mixer bank, knob 6)",
					"presentation": 1,
					"presentation_rect": [
						578,
						176,
						44,
						160
					]
				}
			},
			{
				"box": {
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"parameter_enable": 1,
					"mode": 1,
					"text": "M",
					"texton": "M",
					"patching_rect": [
						770,
						970,
						30,
						18
					],
					"varname": "mute_plaits",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"val1",
								"val2"
							],
							"parameter_longname": "mute_plaits",
							"parameter_shortname": "mute_plaits",
							"parameter_type": 2,
							"parameter_mmax": 1,
							"parameter_modmode": 0
						}
					},
					"activebgoncolor": [
						0.85,
						0.3,
						0.2,
						1
					],
					"id": "obj-328",
					"hint": "Mute (Launchpad: row 6)",
					"presentation": 1,
					"presentation_rect": [
						558,
						346,
						40,
						18
					]
				}
			},
			{
				"box": {
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"parameter_enable": 1,
					"mode": 1,
					"text": "S",
					"texton": "S",
					"patching_rect": [
						804,
						970,
						30,
						18
					],
					"varname": "solo_plaits",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"val1",
								"val2"
							],
							"parameter_longname": "solo_plaits",
							"parameter_shortname": "solo_plaits",
							"parameter_type": 2,
							"parameter_mmax": 1,
							"parameter_modmode": 0
						}
					},
					"activebgoncolor": [
						0.9,
						0.66,
						0.14,
						1
					],
					"id": "obj-329",
					"hint": "Solo (Launchpad: row 7)",
					"presentation": 1,
					"presentation_rect": [
						602,
						346,
						40,
						18
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mute 5",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						770,
						1000,
						110,
						22
					],
					"id": "obj-330"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend solo 5",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						840,
						1000,
						110,
						22
					],
					"id": "obj-331"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "$1 20",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						770,
						1040,
						49,
						22
					],
					"id": "obj-332"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "line~",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"bang"
					],
					"patching_rect": [
						770,
						1070,
						47,
						22
					],
					"id": "obj-333"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						770,
						1110,
						40,
						22
					],
					"id": "obj-334"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						820,
						1110,
						40,
						22
					],
					"id": "obj-335"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send~ ag_bus_L",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						770,
						1150,
						110,
						22
					],
					"id": "obj-336"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send~ ag_bus_R",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						820,
						1180,
						110,
						22
					],
					"id": "obj-337"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						770,
						760,
						44,
						48
					],
					"varname": "sa_plaits",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "sa_plaits",
							"parameter_shortname": "Send A",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.2
							]
						}
					},
					"id": "obj-338",
					"hint": "Send A to Verb (Roto-Control Sends bank)",
					"presentation": 1,
					"presentation_rect": [
						554,
						124,
						44,
						48
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						770,
						1210,
						40,
						22
					],
					"id": "obj-339"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						800,
						1210,
						40,
						22
					],
					"id": "obj-340"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send~ ag_auxa_L",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						770,
						1240,
						117,
						22
					],
					"id": "obj-341"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send~ ag_auxa_R",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						770,
						1270,
						117,
						22
					],
					"id": "obj-342"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						820,
						760,
						44,
						48
					],
					"varname": "sb_plaits",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "sb_plaits",
							"parameter_shortname": "Send B",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.4
							]
						}
					},
					"id": "obj-343",
					"hint": "Send B to Delay",
					"presentation": 1,
					"presentation_rect": [
						602,
						124,
						44,
						48
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						830,
						1210,
						40,
						22
					],
					"id": "obj-344"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						860,
						1210,
						40,
						22
					],
					"id": "obj-345"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send~ ag_auxb_L",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						830,
						1240,
						117,
						22
					],
					"id": "obj-346"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send~ ag_auxb_R",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						830,
						1270,
						117,
						22
					],
					"id": "obj-347"
				}
			},
			{
				"box": {
					"maxclass": "panel",
					"numinlets": 1,
					"numoutlets": 0,
					"background": 1,
					"border": 0,
					"rounded": 8,
					"bgcolor": [
						0.19,
						0.19,
						0.2,
						1
					],
					"patching_rect": [
						920,
						1220,
						100,
						100
					],
					"id": "obj-348",
					"varname": "ui_20",
					"presentation": 1,
					"presentation_rect": [
						658,
						120,
						100,
						254
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Verb",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						920,
						1340,
						66,
						20
					],
					"textcolor": [
						0.6,
						0.6,
						0.6,
						1
					],
					"id": "obj-349",
					"varname": "ui_21",
					"presentation": 1,
					"presentation_rect": [
						770,
						244,
						66,
						18
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "live.gain~",
					"numinlets": 2,
					"numoutlets": 5,
					"outlettype": [
						"signal",
						"signal",
						"",
						"float",
						"list"
					],
					"channels": 2,
					"orientation": 0,
					"showname": 0,
					"shownumber": 1,
					"parameter_enable": 1,
					"patching_rect": [
						920,
						820,
						44,
						140
					],
					"varname": "vol_verb",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "vol_verb",
							"parameter_shortname": "Verb",
							"parameter_type": 0,
							"parameter_mmin": -70,
							"parameter_mmax": 6,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 4,
							"parameter_modmode": 0
						}
					},
					"id": "obj-350",
					"hint": "Verb volume (Roto-Control Mixer bank, knob 7)",
					"presentation": 1,
					"presentation_rect": [
						686,
						176,
						44,
						160
					]
				}
			},
			{
				"box": {
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"parameter_enable": 1,
					"mode": 1,
					"text": "M",
					"texton": "M",
					"patching_rect": [
						920,
						970,
						30,
						18
					],
					"varname": "mute_verb",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"val1",
								"val2"
							],
							"parameter_longname": "mute_verb",
							"parameter_shortname": "mute_verb",
							"parameter_type": 2,
							"parameter_mmax": 1,
							"parameter_modmode": 0
						}
					},
					"activebgoncolor": [
						0.85,
						0.3,
						0.2,
						1
					],
					"id": "obj-351",
					"hint": "Mute (Launchpad: row 6)",
					"presentation": 1,
					"presentation_rect": [
						666,
						346,
						40,
						18
					]
				}
			},
			{
				"box": {
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"parameter_enable": 1,
					"mode": 1,
					"text": "S",
					"texton": "S",
					"patching_rect": [
						954,
						970,
						30,
						18
					],
					"varname": "solo_verb",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"val1",
								"val2"
							],
							"parameter_longname": "solo_verb",
							"parameter_shortname": "solo_verb",
							"parameter_type": 2,
							"parameter_mmax": 1,
							"parameter_modmode": 0
						}
					},
					"activebgoncolor": [
						0.9,
						0.66,
						0.14,
						1
					],
					"id": "obj-352",
					"hint": "Solo (Launchpad: row 7)",
					"presentation": 1,
					"presentation_rect": [
						710,
						346,
						40,
						18
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mute 6",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						920,
						1000,
						110,
						22
					],
					"id": "obj-353"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend solo 6",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						990,
						1000,
						110,
						22
					],
					"id": "obj-354"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "$1 20",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						920,
						1040,
						49,
						22
					],
					"id": "obj-355"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "line~",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"bang"
					],
					"patching_rect": [
						920,
						1070,
						47,
						22
					],
					"id": "obj-356"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						920,
						1110,
						40,
						22
					],
					"id": "obj-357"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						970,
						1110,
						40,
						22
					],
					"id": "obj-358"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send~ ag_bus_L",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						920,
						1150,
						110,
						22
					],
					"id": "obj-359"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send~ ag_bus_R",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						970,
						1180,
						110,
						22
					],
					"id": "obj-360"
				}
			},
			{
				"box": {
					"maxclass": "panel",
					"numinlets": 1,
					"numoutlets": 0,
					"background": 1,
					"border": 0,
					"rounded": 8,
					"bgcolor": [
						0.19,
						0.19,
						0.2,
						1
					],
					"patching_rect": [
						1070,
						1220,
						100,
						100
					],
					"id": "obj-361",
					"varname": "ui_22",
					"presentation": 1,
					"presentation_rect": [
						766,
						120,
						100,
						254
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Delay",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1070,
						1340,
						66,
						20
					],
					"textcolor": [
						0.6,
						0.6,
						0.6,
						1
					],
					"id": "obj-362",
					"varname": "ui_23",
					"presentation": 1,
					"presentation_rect": [
						840,
						244,
						66,
						18
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "live.gain~",
					"numinlets": 2,
					"numoutlets": 5,
					"outlettype": [
						"signal",
						"signal",
						"",
						"float",
						"list"
					],
					"channels": 2,
					"orientation": 0,
					"showname": 0,
					"shownumber": 1,
					"parameter_enable": 1,
					"patching_rect": [
						1070,
						820,
						44,
						140
					],
					"varname": "vol_delay",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "vol_delay",
							"parameter_shortname": "Delay",
							"parameter_type": 0,
							"parameter_mmin": -70,
							"parameter_mmax": 6,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							],
							"parameter_unitstyle": 4,
							"parameter_modmode": 0
						}
					},
					"id": "obj-363",
					"hint": "Delay volume (Roto-Control Mixer bank, knob 8)",
					"presentation": 1,
					"presentation_rect": [
						794,
						176,
						44,
						160
					]
				}
			},
			{
				"box": {
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"parameter_enable": 1,
					"mode": 1,
					"text": "M",
					"texton": "M",
					"patching_rect": [
						1070,
						970,
						30,
						18
					],
					"varname": "mute_delay",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"val1",
								"val2"
							],
							"parameter_longname": "mute_delay",
							"parameter_shortname": "mute_delay",
							"parameter_type": 2,
							"parameter_mmax": 1,
							"parameter_modmode": 0
						}
					},
					"activebgoncolor": [
						0.85,
						0.3,
						0.2,
						1
					],
					"id": "obj-364",
					"hint": "Mute (Launchpad: row 6)",
					"presentation": 1,
					"presentation_rect": [
						774,
						346,
						40,
						18
					]
				}
			},
			{
				"box": {
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"parameter_enable": 1,
					"mode": 1,
					"text": "S",
					"texton": "S",
					"patching_rect": [
						1104,
						970,
						30,
						18
					],
					"varname": "solo_delay",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"val1",
								"val2"
							],
							"parameter_longname": "solo_delay",
							"parameter_shortname": "solo_delay",
							"parameter_type": 2,
							"parameter_mmax": 1,
							"parameter_modmode": 0
						}
					},
					"activebgoncolor": [
						0.9,
						0.66,
						0.14,
						1
					],
					"id": "obj-365",
					"hint": "Solo (Launchpad: row 7)",
					"presentation": 1,
					"presentation_rect": [
						818,
						346,
						40,
						18
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend mute 7",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1070,
						1000,
						110,
						22
					],
					"id": "obj-366"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend solo 7",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1140,
						1000,
						110,
						22
					],
					"id": "obj-367"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "$1 20",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1070,
						1040,
						49,
						22
					],
					"id": "obj-368"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "line~",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"bang"
					],
					"patching_rect": [
						1070,
						1070,
						47,
						22
					],
					"id": "obj-369"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						1070,
						1110,
						40,
						22
					],
					"id": "obj-370"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "*~",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						1120,
						1110,
						40,
						22
					],
					"id": "obj-371"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send~ ag_bus_L",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						1070,
						1150,
						110,
						22
					],
					"id": "obj-372"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "send~ ag_bus_R",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						1120,
						1180,
						110,
						22
					],
					"id": "obj-373"
				}
			},
			{
				"box": {
					"maxclass": "panel",
					"numinlets": 1,
					"numoutlets": 0,
					"background": 1,
					"border": 0,
					"rounded": 8,
					"bgcolor": [
						0.19,
						0.19,
						0.2,
						1
					],
					"patching_rect": [
						1300,
						1220,
						100,
						100
					],
					"id": "obj-374",
					"varname": "ui_24",
					"presentation": 1,
					"presentation_rect": [
						874,
						96,
						116,
						278
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Master",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1300,
						1340,
						66,
						20
					],
					"textcolor": [
						0.6,
						0.6,
						0.6,
						1
					],
					"id": "obj-375",
					"varname": "ui_25",
					"presentation": 1,
					"presentation_rect": [
						904,
						98,
						60,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "receive~ ag_bus_L",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						1300,
						820,
						131,
						22
					],
					"id": "obj-376"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "receive~ ag_bus_R",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						1420,
						820,
						131,
						22
					],
					"id": "obj-377"
				}
			},
			{
				"box": {
					"maxclass": "live.gain~",
					"numinlets": 2,
					"numoutlets": 5,
					"outlettype": [
						"signal",
						"signal",
						"",
						"float",
						"list"
					],
					"channels": 2,
					"orientation": 0,
					"showname": 0,
					"shownumber": 1,
					"parameter_enable": 1,
					"patching_rect": [
						1300,
						860,
						44,
						140
					],
					"varname": "vol_master",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "vol_master",
							"parameter_shortname": "Master",
							"parameter_type": 0,
							"parameter_mmin": -70,
							"parameter_mmax": 6,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								-6
							],
							"parameter_unitstyle": 4,
							"parameter_modmode": 0
						}
					},
					"id": "obj-378",
					"hint": "Master volume (Roto-Control Engine bank, knob 8)",
					"presentation": 1,
					"presentation_rect": [
						940,
						126,
						44,
						238
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "gen~ ag_comp",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"signal"
					],
					"patching_rect": [
						1300,
						840,
						96,
						22
					],
					"id": "obj-379"
				}
			},
			{
				"box": {
					"maxclass": "live.dial",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						"float"
					],
					"parameter_enable": 1,
					"patching_rect": [
						1460,
						840,
						44,
						48
					],
					"varname": "comp",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_longname": "comp",
							"parameter_shortname": "Comp",
							"parameter_type": 0,
							"parameter_mmin": 0,
							"parameter_mmax": 1,
							"parameter_unitstyle": 1,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0.3
							]
						}
					},
					"id": "obj-380",
					"hint": "Master compressor: 0 = off; higher = lower threshold, higher ratio, more make-up (Roto-Control Engine bank, knob 7)",
					"presentation": 1,
					"presentation_rect": [
						880,
						126,
						44,
						48
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend comp",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						1460,
						900,
						96,
						22
					],
					"id": "obj-381"
				}
			},
			{
				"box": {
					"maxclass": "live.text",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"parameter_enable": 1,
					"mode": 1,
					"text": "Rec",
					"texton": "Rec",
					"patching_rect": [
						1600,
						840,
						40,
						20
					],
					"varname": "rec",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"val1",
								"val2"
							],
							"parameter_longname": "rec",
							"parameter_shortname": "rec",
							"parameter_type": 2,
							"parameter_mmax": 1,
							"parameter_modmode": 0
						}
					},
					"activebgoncolor": [
						0.85,
						0.3,
						0.2,
						1
					],
					"id": "obj-382",
					"hint": "Record the master to recordings/AutoGen_<date>_<time>.wav (24 bit); click again to stop",
					"presentation": 1,
					"presentation_rect": [
						762,
						10,
						50,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "v8 ag_rec.js",
					"numinlets": 1,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						1600,
						870,
						96,
						22
					],
					"id": "obj-383"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "sfrecord~ 2",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						"signal"
					],
					"patching_rect": [
						1600,
						940,
						89,
						22
					],
					"id": "obj-384"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						1700,
						900,
						300,
						20
					],
					"id": "obj-385"
				}
			},
			{
				"box": {
					"maxclass": "panel",
					"numinlets": 1,
					"numoutlets": 0,
					"background": 1,
					"border": 0,
					"rounded": 8,
					"bgcolor": [
						0.19,
						0.19,
						0.2,
						1
					],
					"patching_rect": [
						1500,
						1220,
						100,
						100
					],
					"id": "obj-386",
					"varname": "ui_26",
					"presentation": 1,
					"presentation_rect": [
						345,
						124,
						650,
						116
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "panel",
					"numinlets": 1,
					"numoutlets": 0,
					"background": 1,
					"border": 0,
					"rounded": 8,
					"bgcolor": [
						0.19,
						0.19,
						0.2,
						1
					],
					"patching_rect": [
						1500,
						1340,
						100,
						100
					],
					"id": "obj-387",
					"varname": "ui_27",
					"presentation": 1,
					"presentation_rect": [
						345,
						240,
						650,
						130
					],
					"hidden": 1
				}
			},
			{
				"box": {
					"maxclass": "panel",
					"numinlets": 1,
					"numoutlets": 0,
					"background": 1,
					"border": 0,
					"rounded": 8,
					"bgcolor": [
						0.19,
						0.19,
						0.2,
						1
					],
					"patching_rect": [
						1500,
						1460,
						100,
						100
					],
					"id": "obj-388",
					"varname": "ui_28",
					"presentation": 1,
					"presentation_rect": [
						10,
						384,
						980,
						64
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "v8 ag_launchpad.js",
					"numinlets": 2,
					"numoutlets": 2,
					"outlettype": [
						"",
						""
					],
					"patching_rect": [
						20,
						1400,
						138,
						22
					],
					"id": "obj-389"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "midiin @name MIDIIN2",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						20,
						1360,
						152,
						22
					],
					"id": "obj-390"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "midiout @name MIDIOUT2",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						20,
						1440,
						166,
						22
					],
					"id": "obj-391"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "init",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						200,
						1360,
						42,
						22
					],
					"id": "obj-392",
					"hint": "Launchpad Mini MK3 (port MIDIIN2/MIDIOUT2): press init after reconnecting it",
					"varname": "ui_29",
					"presentation": 1,
					"presentation_rect": [
						10,
						458,
						40,
						22
					]
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Launchpad Mini MK3",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						260,
						1360,
						140,
						20
					],
					"textcolor": [
						0.6,
						0.6,
						0.6,
						1
					],
					"id": "obj-393",
					"varname": "ui_30",
					"presentation": 1,
					"presentation_rect": [
						54,
						459,
						140,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "loadbang",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						200,
						1300,
						68,
						22
					],
					"id": "obj-394"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "delay 500",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						200,
						1330,
						75,
						22
					],
					"id": "obj-395"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "closebang",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						400,
						1300,
						75,
						22
					],
					"id": "obj-396"
				}
			},
			{
				"box": {
					"maxclass": "message",
					"text": "release",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						400,
						1330,
						63,
						22
					],
					"id": "obj-397"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "v8 ag_roto.js",
					"numinlets": 2,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						""
					],
					"patching_rect": [
						520,
						1400,
						103,
						22
					],
					"id": "obj-398"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "midiin @name Roto-Control",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						520,
						1360,
						187,
						22
					],
					"id": "obj-399"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "midiout @name Roto-Control",
					"numinlets": 1,
					"numoutlets": 0,
					"outlettype": [],
					"patching_rect": [
						520,
						1440,
						194,
						22
					],
					"id": "obj-400"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "Roto-Control",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						680,
						1330,
						90,
						20
					],
					"id": "obj-401",
					"varname": "ui_31",
					"presentation": 1,
					"presentation_rect": [
						200,
						459,
						90,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "live.tab",
					"numinlets": 1,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						"float"
					],
					"parameter_enable": 1,
					"num_lines_patching": 1,
					"num_lines_presentation": 1,
					"patching_rect": [
						680,
						1360,
						220,
						20
					],
					"varname": "rotopage",
					"saved_attribute_attributes": {
						"valueof": {
							"parameter_enum": [
								"Mixer",
								"Voice",
								"Sends",
								"Engine"
							],
							"parameter_longname": "rotopage",
							"parameter_shortname": "rotopage",
							"parameter_type": 2,
							"parameter_mmax": 3,
							"parameter_unitstyle": 9,
							"parameter_modmode": 0,
							"parameter_initial_enable": 1,
							"parameter_initial": [
								0
							]
						}
					},
					"id": "obj-402",
					"hint": "Roto-Control bank, chosen with the arrows < > on the Roto-Control",
					"presentation": 1,
					"presentation_rect": [
						290,
						459,
						220,
						20
					]
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "prepend page",
					"numinlets": 1,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						680,
						1390,
						96,
						22
					],
					"id": "obj-403"
				}
			},
			{
				"box": {
					"maxclass": "comment",
					"text": "",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						520,
						1480,
						500,
						20
					],
					"textcolor": [
						0.6,
						0.6,
						0.6,
						1
					],
					"id": "obj-404",
					"hint": "Knobs 1-8 of the Roto-Control on the current bank (the Roto-Control display shows fixed names)",
					"varname": "ui_32",
					"presentation": 1,
					"presentation_rect": [
						520,
						459,
						470,
						34
					],
					"linecount": 2
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"source": [
						"obj-9",
						2
					],
					"destination": [
						"obj-10",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-10",
						0
					],
					"destination": [
						"obj-9",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-2",
						0
					],
					"destination": [
						"obj-11",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-11",
						0
					],
					"destination": [
						"obj-9",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-3",
						0
					],
					"destination": [
						"obj-12",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-12",
						0
					],
					"destination": [
						"obj-9",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-9",
						1
					],
					"destination": [
						"obj-13",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-13",
						0
					],
					"destination": [
						"obj-14",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-14",
						0
					],
					"destination": [
						"obj-5",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-13",
						1
					],
					"destination": [
						"obj-15",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-15",
						0
					],
					"destination": [
						"obj-6",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-9",
						1
					],
					"destination": [
						"obj-16",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-16",
						0
					],
					"destination": [
						"obj-9",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-17",
						0
					],
					"destination": [
						"obj-21",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-21",
						0
					],
					"destination": [
						"obj-9",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-18",
						0
					],
					"destination": [
						"obj-22",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-22",
						0
					],
					"destination": [
						"obj-9",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-23",
						0
					],
					"destination": [
						"obj-24",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-24",
						0
					],
					"destination": [
						"obj-9",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-25",
						0
					],
					"destination": [
						"obj-26",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-26",
						0
					],
					"destination": [
						"obj-9",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-27",
						0
					],
					"destination": [
						"obj-28",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-28",
						0
					],
					"destination": [
						"obj-9",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-29",
						0
					],
					"destination": [
						"obj-30",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-30",
						0
					],
					"destination": [
						"obj-9",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-9",
						1
					],
					"destination": [
						"obj-31",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-9",
						0
					],
					"destination": [
						"obj-33",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-33",
						0
					],
					"destination": [
						"obj-34",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-33",
						1
					],
					"destination": [
						"obj-35",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-33",
						2
					],
					"destination": [
						"obj-36",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-33",
						3
					],
					"destination": [
						"obj-37",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-33",
						4
					],
					"destination": [
						"obj-38",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-39",
						0
					],
					"destination": [
						"obj-37",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-40",
						0
					],
					"destination": [
						"obj-37",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-41",
						0
					],
					"destination": [
						"obj-38",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-42",
						0
					],
					"destination": [
						"obj-38",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-34",
						0
					],
					"destination": [
						"obj-44",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-34",
						1
					],
					"destination": [
						"obj-44",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-44",
						0
					],
					"destination": [
						"obj-45",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-33",
						5
					],
					"destination": [
						"obj-46",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-46",
						0
					],
					"destination": [
						"obj-47",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-47",
						0
					],
					"destination": [
						"obj-48",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-48",
						0
					],
					"destination": [
						"obj-45",
						7
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-46",
						1
					],
					"destination": [
						"obj-49",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-49",
						0
					],
					"destination": [
						"obj-50",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-46",
						2
					],
					"destination": [
						"obj-45",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-45",
						0
					],
					"destination": [
						"obj-51",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-45",
						1
					],
					"destination": [
						"obj-52",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-50",
						0
					],
					"destination": [
						"obj-51",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-50",
						0
					],
					"destination": [
						"obj-52",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-43",
						0
					],
					"destination": [
						"obj-53",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-53",
						0
					],
					"destination": [
						"obj-45",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-43",
						0
					],
					"destination": [
						"obj-54",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-54",
						0
					],
					"destination": [
						"obj-45",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-43",
						0
					],
					"destination": [
						"obj-55",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-55",
						0
					],
					"destination": [
						"obj-45",
						7
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-34",
						0
					],
					"destination": [
						"obj-56",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-34",
						1
					],
					"destination": [
						"obj-56",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-33",
						6
					],
					"destination": [
						"obj-56",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-43",
						0
					],
					"destination": [
						"obj-57",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-57",
						0
					],
					"destination": [
						"obj-56",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-43",
						0
					],
					"destination": [
						"obj-58",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-58",
						0
					],
					"destination": [
						"obj-56",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-43",
						0
					],
					"destination": [
						"obj-59",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-59",
						0
					],
					"destination": [
						"obj-56",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-33",
						7
					],
					"destination": [
						"obj-60",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-60",
						0
					],
					"destination": [
						"obj-61",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-61",
						0
					],
					"destination": [
						"obj-62",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-60",
						1
					],
					"destination": [
						"obj-65",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-65",
						0
					],
					"destination": [
						"obj-64",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-60",
						5
					],
					"destination": [
						"obj-64",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-62",
						0
					],
					"destination": [
						"obj-64",
						6
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-64",
						0
					],
					"destination": [
						"obj-63",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-43",
						0
					],
					"destination": [
						"obj-66",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-66",
						0
					],
					"destination": [
						"obj-64",
						6
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-60",
						2
					],
					"destination": [
						"obj-68",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-68",
						0
					],
					"destination": [
						"obj-67",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-60",
						5
					],
					"destination": [
						"obj-67",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-62",
						0
					],
					"destination": [
						"obj-67",
						6
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-67",
						0
					],
					"destination": [
						"obj-63",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-43",
						0
					],
					"destination": [
						"obj-69",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-69",
						0
					],
					"destination": [
						"obj-67",
						6
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-60",
						3
					],
					"destination": [
						"obj-71",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-71",
						0
					],
					"destination": [
						"obj-70",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-60",
						5
					],
					"destination": [
						"obj-70",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-62",
						0
					],
					"destination": [
						"obj-70",
						6
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-70",
						0
					],
					"destination": [
						"obj-63",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-43",
						0
					],
					"destination": [
						"obj-72",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-72",
						0
					],
					"destination": [
						"obj-70",
						6
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-60",
						4
					],
					"destination": [
						"obj-74",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-74",
						0
					],
					"destination": [
						"obj-73",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-60",
						5
					],
					"destination": [
						"obj-73",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-62",
						0
					],
					"destination": [
						"obj-73",
						6
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-73",
						0
					],
					"destination": [
						"obj-63",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-43",
						0
					],
					"destination": [
						"obj-75",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-75",
						0
					],
					"destination": [
						"obj-73",
						6
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-8",
						0
					],
					"destination": [
						"obj-78",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-78",
						0
					],
					"destination": [
						"obj-77",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-76",
						0
					],
					"destination": [
						"obj-79",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-79",
						0
					],
					"destination": [
						"obj-77",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-80",
						0
					],
					"destination": [
						"obj-81",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-81",
						0
					],
					"destination": [
						"obj-34",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-82",
						0
					],
					"destination": [
						"obj-83",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-83",
						0
					],
					"destination": [
						"obj-34",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-84",
						0
					],
					"destination": [
						"obj-85",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-85",
						0
					],
					"destination": [
						"obj-34",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-86",
						0
					],
					"destination": [
						"obj-87",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-87",
						0
					],
					"destination": [
						"obj-34",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-88",
						0
					],
					"destination": [
						"obj-89",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-89",
						0
					],
					"destination": [
						"obj-9",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-90",
						0
					],
					"destination": [
						"obj-91",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-91",
						0
					],
					"destination": [
						"obj-34",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-92",
						0
					],
					"destination": [
						"obj-93",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-93",
						0
					],
					"destination": [
						"obj-34",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-94",
						0
					],
					"destination": [
						"obj-95",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-95",
						0
					],
					"destination": [
						"obj-34",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-96",
						0
					],
					"destination": [
						"obj-97",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-97",
						0
					],
					"destination": [
						"obj-9",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-98",
						0
					],
					"destination": [
						"obj-99",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-99",
						0
					],
					"destination": [
						"obj-35",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-100",
						0
					],
					"destination": [
						"obj-101",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-101",
						0
					],
					"destination": [
						"obj-35",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-102",
						0
					],
					"destination": [
						"obj-103",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-103",
						0
					],
					"destination": [
						"obj-35",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-104",
						0
					],
					"destination": [
						"obj-105",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-105",
						0
					],
					"destination": [
						"obj-35",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-106",
						0
					],
					"destination": [
						"obj-107",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-107",
						0
					],
					"destination": [
						"obj-35",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-108",
						0
					],
					"destination": [
						"obj-109",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-109",
						0
					],
					"destination": [
						"obj-35",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-110",
						0
					],
					"destination": [
						"obj-111",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-111",
						0
					],
					"destination": [
						"obj-35",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-112",
						0
					],
					"destination": [
						"obj-113",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-113",
						0
					],
					"destination": [
						"obj-9",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-114",
						0
					],
					"destination": [
						"obj-115",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-115",
						0
					],
					"destination": [
						"obj-36",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-116",
						0
					],
					"destination": [
						"obj-117",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-117",
						0
					],
					"destination": [
						"obj-36",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-118",
						0
					],
					"destination": [
						"obj-119",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-119",
						0
					],
					"destination": [
						"obj-36",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-120",
						0
					],
					"destination": [
						"obj-121",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-121",
						0
					],
					"destination": [
						"obj-36",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-122",
						0
					],
					"destination": [
						"obj-123",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-123",
						0
					],
					"destination": [
						"obj-36",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-124",
						0
					],
					"destination": [
						"obj-125",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-125",
						0
					],
					"destination": [
						"obj-36",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-126",
						0
					],
					"destination": [
						"obj-127",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-127",
						0
					],
					"destination": [
						"obj-36",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-128",
						0
					],
					"destination": [
						"obj-129",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-129",
						0
					],
					"destination": [
						"obj-46",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-130",
						0
					],
					"destination": [
						"obj-131",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-131",
						0
					],
					"destination": [
						"obj-46",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-132",
						0
					],
					"destination": [
						"obj-133",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-133",
						0
					],
					"destination": [
						"obj-9",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-134",
						0
					],
					"destination": [
						"obj-135",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-135",
						0
					],
					"destination": [
						"obj-9",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-136",
						0
					],
					"destination": [
						"obj-137",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-137",
						0
					],
					"destination": [
						"obj-9",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-138",
						0
					],
					"destination": [
						"obj-139",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-139",
						0
					],
					"destination": [
						"obj-9",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-140",
						0
					],
					"destination": [
						"obj-141",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-141",
						0
					],
					"destination": [
						"obj-9",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-142",
						0
					],
					"destination": [
						"obj-143",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-143",
						0
					],
					"destination": [
						"obj-9",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-144",
						0
					],
					"destination": [
						"obj-145",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-145",
						0
					],
					"destination": [
						"obj-9",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-146",
						0
					],
					"destination": [
						"obj-147",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-147",
						0
					],
					"destination": [
						"obj-56",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-148",
						0
					],
					"destination": [
						"obj-149",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-149",
						0
					],
					"destination": [
						"obj-56",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-150",
						0
					],
					"destination": [
						"obj-151",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-151",
						0
					],
					"destination": [
						"obj-56",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-152",
						0
					],
					"destination": [
						"obj-153",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-153",
						0
					],
					"destination": [
						"obj-56",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-154",
						0
					],
					"destination": [
						"obj-155",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-155",
						0
					],
					"destination": [
						"obj-56",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-156",
						0
					],
					"destination": [
						"obj-157",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-157",
						0
					],
					"destination": [
						"obj-56",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-158",
						0
					],
					"destination": [
						"obj-159",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-159",
						0
					],
					"destination": [
						"obj-9",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-160",
						0
					],
					"destination": [
						"obj-161",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-161",
						0
					],
					"destination": [
						"obj-60",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-162",
						0
					],
					"destination": [
						"obj-163",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-163",
						0
					],
					"destination": [
						"obj-60",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-164",
						0
					],
					"destination": [
						"obj-165",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-165",
						0
					],
					"destination": [
						"obj-60",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-166",
						0
					],
					"destination": [
						"obj-167",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-167",
						0
					],
					"destination": [
						"obj-9",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-168",
						0
					],
					"destination": [
						"obj-169",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-169",
						0
					],
					"destination": [
						"obj-60",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-170",
						0
					],
					"destination": [
						"obj-171",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-171",
						0
					],
					"destination": [
						"obj-60",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-172",
						0
					],
					"destination": [
						"obj-173",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-173",
						0
					],
					"destination": [
						"obj-9",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-174",
						0
					],
					"destination": [
						"obj-175",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-175",
						0
					],
					"destination": [
						"obj-9",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-176",
						0
					],
					"destination": [
						"obj-177",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-177",
						0
					],
					"destination": [
						"obj-37",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-178",
						0
					],
					"destination": [
						"obj-179",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-179",
						0
					],
					"destination": [
						"obj-37",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-180",
						0
					],
					"destination": [
						"obj-181",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-181",
						0
					],
					"destination": [
						"obj-37",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-182",
						0
					],
					"destination": [
						"obj-183",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-183",
						0
					],
					"destination": [
						"obj-37",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-184",
						0
					],
					"destination": [
						"obj-185",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-185",
						0
					],
					"destination": [
						"obj-37",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-186",
						0
					],
					"destination": [
						"obj-187",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-187",
						0
					],
					"destination": [
						"obj-37",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-188",
						0
					],
					"destination": [
						"obj-189",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-189",
						0
					],
					"destination": [
						"obj-37",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-190",
						0
					],
					"destination": [
						"obj-191",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-191",
						0
					],
					"destination": [
						"obj-37",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-192",
						0
					],
					"destination": [
						"obj-193",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-193",
						0
					],
					"destination": [
						"obj-38",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-194",
						0
					],
					"destination": [
						"obj-195",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-195",
						0
					],
					"destination": [
						"obj-38",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-196",
						0
					],
					"destination": [
						"obj-197",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-197",
						0
					],
					"destination": [
						"obj-38",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-198",
						0
					],
					"destination": [
						"obj-199",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-199",
						0
					],
					"destination": [
						"obj-38",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-200",
						0
					],
					"destination": [
						"obj-201",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-201",
						0
					],
					"destination": [
						"obj-38",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-202",
						0
					],
					"destination": [
						"obj-203",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-203",
						0
					],
					"destination": [
						"obj-38",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-204",
						0
					],
					"destination": [
						"obj-205",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-205",
						0
					],
					"destination": [
						"obj-38",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-206",
						0
					],
					"destination": [
						"obj-207",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-207",
						0
					],
					"destination": [
						"obj-38",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-208",
						0
					],
					"destination": [
						"obj-209",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-213",
						0
					],
					"destination": [
						"obj-215",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-215",
						0
					],
					"destination": [
						"obj-208",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-214",
						0
					],
					"destination": [
						"obj-216",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-216",
						0
					],
					"destination": [
						"obj-208",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-209",
						0
					],
					"destination": [
						"obj-217",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-217",
						0
					],
					"destination": [
						"obj-218",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-212",
						0
					],
					"destination": [
						"obj-219",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-212",
						1
					],
					"destination": [
						"obj-220",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-218",
						0
					],
					"destination": [
						"obj-219",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-218",
						0
					],
					"destination": [
						"obj-220",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-219",
						0
					],
					"destination": [
						"obj-221",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-220",
						0
					],
					"destination": [
						"obj-222",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-34",
						0
					],
					"destination": [
						"obj-212",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-34",
						1
					],
					"destination": [
						"obj-212",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-219",
						0
					],
					"destination": [
						"obj-224",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-220",
						0
					],
					"destination": [
						"obj-225",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-223",
						0
					],
					"destination": [
						"obj-224",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-223",
						0
					],
					"destination": [
						"obj-225",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-224",
						0
					],
					"destination": [
						"obj-226",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-225",
						0
					],
					"destination": [
						"obj-227",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-219",
						0
					],
					"destination": [
						"obj-229",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-220",
						0
					],
					"destination": [
						"obj-230",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-228",
						0
					],
					"destination": [
						"obj-229",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-228",
						0
					],
					"destination": [
						"obj-230",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-229",
						0
					],
					"destination": [
						"obj-231",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-230",
						0
					],
					"destination": [
						"obj-232",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-236",
						0
					],
					"destination": [
						"obj-238",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-238",
						0
					],
					"destination": [
						"obj-208",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-237",
						0
					],
					"destination": [
						"obj-239",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-239",
						0
					],
					"destination": [
						"obj-208",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-209",
						1
					],
					"destination": [
						"obj-240",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-240",
						0
					],
					"destination": [
						"obj-241",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-235",
						0
					],
					"destination": [
						"obj-242",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-235",
						1
					],
					"destination": [
						"obj-243",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-241",
						0
					],
					"destination": [
						"obj-242",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-241",
						0
					],
					"destination": [
						"obj-243",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-242",
						0
					],
					"destination": [
						"obj-244",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-243",
						0
					],
					"destination": [
						"obj-245",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-35",
						0
					],
					"destination": [
						"obj-235",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-35",
						1
					],
					"destination": [
						"obj-235",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-242",
						0
					],
					"destination": [
						"obj-247",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-243",
						0
					],
					"destination": [
						"obj-248",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-246",
						0
					],
					"destination": [
						"obj-247",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-246",
						0
					],
					"destination": [
						"obj-248",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-247",
						0
					],
					"destination": [
						"obj-249",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-248",
						0
					],
					"destination": [
						"obj-250",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-242",
						0
					],
					"destination": [
						"obj-252",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-243",
						0
					],
					"destination": [
						"obj-253",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-251",
						0
					],
					"destination": [
						"obj-252",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-251",
						0
					],
					"destination": [
						"obj-253",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-252",
						0
					],
					"destination": [
						"obj-254",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-253",
						0
					],
					"destination": [
						"obj-255",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-259",
						0
					],
					"destination": [
						"obj-261",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-261",
						0
					],
					"destination": [
						"obj-208",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-260",
						0
					],
					"destination": [
						"obj-262",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-262",
						0
					],
					"destination": [
						"obj-208",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-209",
						2
					],
					"destination": [
						"obj-263",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-263",
						0
					],
					"destination": [
						"obj-264",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-258",
						0
					],
					"destination": [
						"obj-265",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-258",
						1
					],
					"destination": [
						"obj-266",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-264",
						0
					],
					"destination": [
						"obj-265",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-264",
						0
					],
					"destination": [
						"obj-266",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-265",
						0
					],
					"destination": [
						"obj-267",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-266",
						0
					],
					"destination": [
						"obj-268",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-36",
						0
					],
					"destination": [
						"obj-258",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-36",
						1
					],
					"destination": [
						"obj-258",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-265",
						0
					],
					"destination": [
						"obj-270",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-266",
						0
					],
					"destination": [
						"obj-271",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-269",
						0
					],
					"destination": [
						"obj-270",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-269",
						0
					],
					"destination": [
						"obj-271",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-270",
						0
					],
					"destination": [
						"obj-272",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-271",
						0
					],
					"destination": [
						"obj-273",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-265",
						0
					],
					"destination": [
						"obj-275",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-266",
						0
					],
					"destination": [
						"obj-276",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-274",
						0
					],
					"destination": [
						"obj-275",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-274",
						0
					],
					"destination": [
						"obj-276",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-275",
						0
					],
					"destination": [
						"obj-277",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-276",
						0
					],
					"destination": [
						"obj-278",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-282",
						0
					],
					"destination": [
						"obj-284",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-284",
						0
					],
					"destination": [
						"obj-208",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-283",
						0
					],
					"destination": [
						"obj-285",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-285",
						0
					],
					"destination": [
						"obj-208",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-209",
						3
					],
					"destination": [
						"obj-286",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-286",
						0
					],
					"destination": [
						"obj-287",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-281",
						0
					],
					"destination": [
						"obj-288",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-281",
						1
					],
					"destination": [
						"obj-289",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-287",
						0
					],
					"destination": [
						"obj-288",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-287",
						0
					],
					"destination": [
						"obj-289",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-288",
						0
					],
					"destination": [
						"obj-290",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-289",
						0
					],
					"destination": [
						"obj-291",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-51",
						0
					],
					"destination": [
						"obj-281",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-52",
						0
					],
					"destination": [
						"obj-281",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-288",
						0
					],
					"destination": [
						"obj-293",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-289",
						0
					],
					"destination": [
						"obj-294",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-292",
						0
					],
					"destination": [
						"obj-293",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-292",
						0
					],
					"destination": [
						"obj-294",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-293",
						0
					],
					"destination": [
						"obj-295",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-294",
						0
					],
					"destination": [
						"obj-296",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-288",
						0
					],
					"destination": [
						"obj-298",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-289",
						0
					],
					"destination": [
						"obj-299",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-297",
						0
					],
					"destination": [
						"obj-298",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-297",
						0
					],
					"destination": [
						"obj-299",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-298",
						0
					],
					"destination": [
						"obj-300",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-299",
						0
					],
					"destination": [
						"obj-301",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-305",
						0
					],
					"destination": [
						"obj-307",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-307",
						0
					],
					"destination": [
						"obj-208",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-306",
						0
					],
					"destination": [
						"obj-308",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-308",
						0
					],
					"destination": [
						"obj-208",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-209",
						4
					],
					"destination": [
						"obj-309",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-309",
						0
					],
					"destination": [
						"obj-310",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-304",
						0
					],
					"destination": [
						"obj-311",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-304",
						1
					],
					"destination": [
						"obj-312",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-310",
						0
					],
					"destination": [
						"obj-311",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-310",
						0
					],
					"destination": [
						"obj-312",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-311",
						0
					],
					"destination": [
						"obj-313",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-312",
						0
					],
					"destination": [
						"obj-314",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-56",
						0
					],
					"destination": [
						"obj-304",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-56",
						1
					],
					"destination": [
						"obj-304",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-311",
						0
					],
					"destination": [
						"obj-316",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-312",
						0
					],
					"destination": [
						"obj-317",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-315",
						0
					],
					"destination": [
						"obj-316",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-315",
						0
					],
					"destination": [
						"obj-317",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-316",
						0
					],
					"destination": [
						"obj-318",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-317",
						0
					],
					"destination": [
						"obj-319",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-311",
						0
					],
					"destination": [
						"obj-321",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-312",
						0
					],
					"destination": [
						"obj-322",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-320",
						0
					],
					"destination": [
						"obj-321",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-320",
						0
					],
					"destination": [
						"obj-322",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-321",
						0
					],
					"destination": [
						"obj-323",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-322",
						0
					],
					"destination": [
						"obj-324",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-328",
						0
					],
					"destination": [
						"obj-330",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-330",
						0
					],
					"destination": [
						"obj-208",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-329",
						0
					],
					"destination": [
						"obj-331",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-331",
						0
					],
					"destination": [
						"obj-208",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-209",
						5
					],
					"destination": [
						"obj-332",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-332",
						0
					],
					"destination": [
						"obj-333",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-327",
						0
					],
					"destination": [
						"obj-334",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-327",
						1
					],
					"destination": [
						"obj-335",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-333",
						0
					],
					"destination": [
						"obj-334",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-333",
						0
					],
					"destination": [
						"obj-335",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-334",
						0
					],
					"destination": [
						"obj-336",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-335",
						0
					],
					"destination": [
						"obj-337",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-63",
						0
					],
					"destination": [
						"obj-327",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-63",
						0
					],
					"destination": [
						"obj-327",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-334",
						0
					],
					"destination": [
						"obj-339",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-335",
						0
					],
					"destination": [
						"obj-340",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-338",
						0
					],
					"destination": [
						"obj-339",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-338",
						0
					],
					"destination": [
						"obj-340",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-339",
						0
					],
					"destination": [
						"obj-341",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-340",
						0
					],
					"destination": [
						"obj-342",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-334",
						0
					],
					"destination": [
						"obj-344",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-335",
						0
					],
					"destination": [
						"obj-345",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-343",
						0
					],
					"destination": [
						"obj-344",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-343",
						0
					],
					"destination": [
						"obj-345",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-344",
						0
					],
					"destination": [
						"obj-346",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-345",
						0
					],
					"destination": [
						"obj-347",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-351",
						0
					],
					"destination": [
						"obj-353",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-353",
						0
					],
					"destination": [
						"obj-208",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-352",
						0
					],
					"destination": [
						"obj-354",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-354",
						0
					],
					"destination": [
						"obj-208",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-209",
						6
					],
					"destination": [
						"obj-355",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-355",
						0
					],
					"destination": [
						"obj-356",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-350",
						0
					],
					"destination": [
						"obj-357",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-350",
						1
					],
					"destination": [
						"obj-358",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-356",
						0
					],
					"destination": [
						"obj-357",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-356",
						0
					],
					"destination": [
						"obj-358",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-357",
						0
					],
					"destination": [
						"obj-359",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-358",
						0
					],
					"destination": [
						"obj-360",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-37",
						0
					],
					"destination": [
						"obj-350",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-37",
						1
					],
					"destination": [
						"obj-350",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-364",
						0
					],
					"destination": [
						"obj-366",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-366",
						0
					],
					"destination": [
						"obj-208",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-365",
						0
					],
					"destination": [
						"obj-367",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-367",
						0
					],
					"destination": [
						"obj-208",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-209",
						7
					],
					"destination": [
						"obj-368",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-368",
						0
					],
					"destination": [
						"obj-369",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-363",
						0
					],
					"destination": [
						"obj-370",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-363",
						1
					],
					"destination": [
						"obj-371",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-369",
						0
					],
					"destination": [
						"obj-370",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-369",
						0
					],
					"destination": [
						"obj-371",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-370",
						0
					],
					"destination": [
						"obj-372",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-371",
						0
					],
					"destination": [
						"obj-373",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-38",
						0
					],
					"destination": [
						"obj-363",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-38",
						1
					],
					"destination": [
						"obj-363",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-376",
						0
					],
					"destination": [
						"obj-379",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-377",
						0
					],
					"destination": [
						"obj-379",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-379",
						0
					],
					"destination": [
						"obj-378",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-379",
						1
					],
					"destination": [
						"obj-378",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-378",
						0
					],
					"destination": [
						"obj-7",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-378",
						1
					],
					"destination": [
						"obj-7",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-380",
						0
					],
					"destination": [
						"obj-381",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-381",
						0
					],
					"destination": [
						"obj-379",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-382",
						0
					],
					"destination": [
						"obj-383",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-383",
						0
					],
					"destination": [
						"obj-384",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-378",
						0
					],
					"destination": [
						"obj-384",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-378",
						1
					],
					"destination": [
						"obj-384",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-383",
						1
					],
					"destination": [
						"obj-385",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-9",
						1
					],
					"destination": [
						"obj-389",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-390",
						0
					],
					"destination": [
						"obj-389",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-389",
						0
					],
					"destination": [
						"obj-391",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-389",
						1
					],
					"destination": [
						"obj-9",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-392",
						0
					],
					"destination": [
						"obj-389",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-394",
						0
					],
					"destination": [
						"obj-395",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-395",
						0
					],
					"destination": [
						"obj-392",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-396",
						0
					],
					"destination": [
						"obj-397",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-397",
						0
					],
					"destination": [
						"obj-389",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-399",
						0
					],
					"destination": [
						"obj-398",
						1
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-398",
						0
					],
					"destination": [
						"obj-400",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-397",
						0
					],
					"destination": [
						"obj-398",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-402",
						0
					],
					"destination": [
						"obj-403",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-403",
						0
					],
					"destination": [
						"obj-398",
						0
					]
				}
			},
			{
				"patchline": {
					"source": [
						"obj-398",
						2
					],
					"destination": [
						"obj-404",
						0
					]
				}
			}
		],
		"openinpresentation": 1
	}
}
