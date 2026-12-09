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
			100,
			100,
			640,
			360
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
					"text": "Mutable Instruments ports by Volker Böhm (vb.mi-dev), built for Windows: if a box is dashed, the external did not load",
					"numinlets": 1,
					"numoutlets": 0,
					"patching_rect": [
						20,
						20,
						600,
						20
					],
					"id": "obj-1"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "vb.mi.rngs~",
					"numinlets": 7,
					"numoutlets": 2,
					"outlettype": [
						"signal",
						"signal"
					],
					"patching_rect": [
						20,
						60,
						89,
						22
					],
					"id": "obj-2"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "vb.mi.clds~",
					"numinlets": 5,
					"numoutlets": 3,
					"outlettype": [
						"signal",
						"signal",
						""
					],
					"patching_rect": [
						160,
						60,
						89,
						22
					],
					"id": "obj-3"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "vb.mi.plts~",
					"numinlets": 7,
					"numoutlets": 3,
					"outlettype": [
						"signal",
						"signal",
						""
					],
					"patching_rect": [
						300,
						60,
						89,
						22
					],
					"id": "obj-4"
				}
			},
			{
				"box": {
					"maxclass": "newobj",
					"text": "vb.mi.mrbls~",
					"numinlets": 6,
					"numoutlets": 7,
					"outlettype": [
						"signal",
						"signal",
						"signal",
						"signal",
						"signal",
						"signal",
						""
					],
					"patching_rect": [
						440,
						60,
						96,
						22
					],
					"id": "obj-5"
				}
			}
		],
		"lines": []
	}
}
