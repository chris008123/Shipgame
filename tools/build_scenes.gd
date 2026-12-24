extends Node
## Generated the first version of the scenes and tilesets.
## WARNING: running this again overwrites any changes made in the editor to
## any scene in Scenes, UI or Characters.
## godot --headless res://tools/build_scenes.tscn -- --overwrite

const SPRITES := "res://Assets/Sprites/"
const NIGHT := Color("3d4a80")
const FLAME := Color("ffb357")

## Collision boxes at the foot of each prop. Anything missing can be walked over.
const SOLID := {
	"tree0": Vector2(14, 8), "tree1": Vector2(14, 8), "tree2": Vector2(14, 8),
	"tree_dead": Vector2(12, 8), "pine0": Vector2(12, 8), "pine1": Vector2(12, 8),
	"barrel": Vector2(20, 10), "crate": Vector2(24, 14), "cart": Vector2(48, 16),
	"well": Vector2(40, 20), "fence": Vector2(32, 6), "sign": Vector2(8, 6),
	"rock0": Vector2(22, 8), "rock1": Vector2(14, 6), "bush0": Vector2(22, 8),
	"bush1": Vector2(22, 8), "log": Vector2(40, 10), "stump": Vector2(22, 10),
	"pillar": Vector2(30, 14), "pillar_broken": Vector2(30, 14),
}

## Name, then x and y of the bottom centre. Positions follow the guide's map.
const VILLAGE_PROPS := [
	["barrel", 652, 227],
	["barrel", 670, 235],
	["bush0", 437, 34],
	["bush0", 304, 35],
	["bush0", 123, 64],
	["bush0", 603, 80],
	["bush0", 30, 215],
	["bush0", 688, 352],
	["bush0", 355, 379],
	["bush0", 295, 405],
	["bush0", 232, 472],
	["bush0", 632, 505],
	["bush0", 500, 519],
	["bush0", 569, 521],
	["bush0", 597, 532],
	["bush0", 621, 544],
	["bush1", 640, 78],
	["bush1", 104, 244],
	["bush1", 46, 343],
	["bush1", 673, 464],
	["bush1", 432, 518],
	["bush1", 230, 520],
	["bush1", 354, 522],
	["bush1", 275, 526],
	["cart", 488, 230],
	["crate", 520, 216],
	["crate", 81, 454],
	["fence", 526, 99],
	["fence", 494, 99],
	["fence", 296, 99],
	["fence", 264, 99],
	["fence", 232, 99],
	["fence", 462, 99],
	["fern", 230, 244],
	["fern", 705, 249],
	["fern", 576, 326],
	["fern", 504, 343],
	["fern", 696, 387],
	["fern", 40, 462],
	["fern", 462, 504],
	["fern", 308, 505],
	["fern", 598, 508],
	["fern", 660, 516],
	["fern", 537, 520],
	["fern", 72, 525],
	["fern", 391, 528],
	["mushroom", 259, 156],
	["mushroom", 269, 441],
	["mushroom", 561, 486],
	["mushroom", 382, 494],
	["pine0", 30, 86],
	["pine0", 709, 429],
	["reeds", 299, 473],
	["reeds", 440, 480],
	["reeds", 313, 486],
	["rock0", 494, 406],
	["rock1", 425, 79],
	["rock1", 135, 93],
	["rock1", 257, 368],
	["rock1", 60, 395],
	["rock1", 426, 413],
	["rock1", 134, 505],
	["rock1", 170, 511],
	["rock1", 102, 513],
	["sign", 449, 128],
	["stump", 513, 505],
	["toy_boat", 417, 470],
	["tree0", 704, 136],
	["tree0", 81, 320],
	["tree1", 296, 201],
	["tree2", 670, 345],
	["tree_dead", 510, 169],
	["well", 270, 233],
]

## Ground corners that are path or water: row, first column, last column.
const PATH := [
	[0, 22, 24], [1, 22, 24], [2, 22, 24], [3, 22, 24], [4, 22, 24], [5, 22, 24],
	[6, 22, 24], [7, 22, 24], [8, 22, 24], [9, 22, 24], [10, 22, 24], [11, 22, 24],
	[12, 22, 24], [13, 22, 24], [14, 22, 24], [14, 9, 11], [14, 35, 36],
	[15, 9, 11], [15, 21, 26], [15, 34, 36], [16, 10, 15], [16, 19, 28], [16, 31, 36],
	[17, 10, 35], [18, 11, 35], [19, 15, 32], [20, 17, 29], [21, 17, 29], [22, 16, 31],
	[23, 15, 19], [23, 23, 24], [23, 27, 31], [24, 14, 17], [24, 29, 31],
	[25, 13, 16], [25, 30, 32], [26, 12, 16], [26, 30, 34], [27, 12, 15], [27, 30, 35],
	[28, 8, 14], [28, 32, 37], [29, 9, 11], [29, 35, 37],
]
const POND := [[26, 21, 26], [27, 20, 27], [28, 19, 27], [29, 19, 27]]
const MAP := Vector2i(46, 34)

const FOREST_MAP := Vector2i(52, 42)
const FOREST_PROPS := [
	["bush0", 62, 366],
	["bush0", 108, 443],
	["bush0", 170, 382],
	["bush0", 214, 277],
	["bush0", 216, 419],
	["bush0", 277, 289],
	["bush0", 287, 442],
	["bush0", 295, 418],
	["bush0", 305, 388],
	["bush0", 313, 454],
	["bush0", 332, 168],
	["bush0", 342, 672],
	["bush0", 366, 648],
	["bush0", 449, 672],
	["bush0", 451, 265],
	["bush0", 473, 492],
	["bush0", 478, 672],
	["bush0", 507, 643],
	["bush0", 533, 616],
	["bush0", 544, 639],
	["bush0", 551, 462],
	["bush0", 598, 432],
	["bush0", 619, 203],
	["bush0", 704, 526],
	["bush1", 142, 435],
	["bush1", 217, 395],
	["bush1", 264, 424],
	["bush1", 333, 646],
	["bush1", 348, 249],
	["bush1", 365, 478],
	["bush1", 397, 672],
	["bush1", 508, 468],
	["bush1", 553, 488],
	["bush1", 577, 441],
	["bush1", 652, 522],
	["bush1", 787, 544],
	["bush1", 789, 495],
	["fern", 27, 406],
	["fern", 37, 378],
	["fern", 44, 431],
	["fern", 62, 413],
	["fern", 101, 416],
	["fern", 120, 358],
	["fern", 132, 403],
	["fern", 162, 408],
	["fern", 181, 353],
	["fern", 266, 309],
	["fern", 325, 195],
	["fern", 332, 515],
	["fern", 355, 272],
	["fern", 359, 616],
	["fern", 366, 301],
	["fern", 375, 61],
	["fern", 424, 672],
	["fern", 432, 568],
	["fern", 457, 572],
	["fern", 458, 210],
	["fern", 463, 541],
	["fern", 465, 117],
	["fern", 469, 173],
	["fern", 475, 460],
	["fern", 478, 517],
	["fern", 478, 660],
	["fern", 497, 336],
	["fern", 502, 672],
	["fern", 594, 475],
	["fern", 643, 263],
	["fern", 646, 221],
	["fern", 679, 510],
	["fern", 690, 466],
	["fern", 738, 319],
	["fern", 744, 225],
	["fern", 748, 506],
	["fern", 752, 274],
	["fern", 761, 247],
	["fern", 772, 519],
	["fern", 813, 161],
	["log", 334, 432],
	["mushroom", 75, 294],
	["mushroom", 177, 284],
	["mushroom", 504, 556],
	["mushroom", 742, 339],
	["mushroom", 752, 417],
	["mushroom", 753, 192],
	["pine0", 23, 580],
	["pine0", 71, 493],
	["pine0", 75, 661],
	["pine0", 102, 239],
	["pine0", 109, 635],
	["pine0", 122, 140],
	["pine0", 129, 581],
	["pine0", 131, 175],
	["pine0", 133, 612],
	["pine0", 144, 229],
	["pine0", 145, 120],
	["pine0", 148, 153],
	["pine0", 168, 104],
	["pine0", 174, 263],
	["pine0", 179, 128],
	["pine0", 191, 237],
	["pine0", 192, 89],
	["pine0", 214, 146],
	["pine0", 237, 172],
	["pine0", 240, 526],
	["pine0", 265, 84],
	["pine0", 272, 552],
	["pine0", 280, 262],
	["pine0", 301, 522],
	["pine0", 305, 556],
	["pine0", 347, 551],
	["pine0", 349, 93],
	["pine0", 350, 149],
	["pine0", 471, 296],
	["pine0", 500, 148],
	["pine0", 527, 163],
	["pine0", 532, 312],
	["pine0", 535, 343],
	["pine0", 538, 191],
	["pine0", 538, 557],
	["pine0", 564, 96],
	["pine0", 577, 649],
	["pine0", 584, 313],
	["pine0", 588, 84],
	["pine0", 670, 608],
	["pine0", 674, 635],
	["pine0", 681, 661],
	["pine0", 743, 644],
	["pine0", 768, 338],
	["pine0", 781, 642],
	["pine0", 797, 273],
	["pine0", 807, 312],
	["pine1", 94, 523],
	["pine1", 101, 263],
	["pine1", 114, 550],
	["pine1", 141, 200],
	["pine1", 178, 165],
	["pine1", 223, 206],
	["pine1", 231, 114],
	["pine1", 320, 84],
	["pine1", 503, 297],
	["pine1", 559, 325],
	["pine1", 586, 123],
	["pine1", 619, 323],
	["pine1", 620, 111],
	["pine1", 669, 572],
	["pine1", 712, 657],
	["pine1", 745, 99],
	["pine1", 751, 620],
	["pine1", 756, 587],
	["pine1", 803, 665],
	["reeds", 481, 448],
	["reeds", 542, 441],
	["rock0", 497, 608],
	["rock1", 179, 435],
	["rock1", 253, 398],
	["rock1", 334, 487],
	["rock1", 343, 221],
	["rock1", 382, 92],
	["rock1", 471, 78],
	["rock1", 520, 352],
	["rock1", 530, 581],
	["rock1", 645, 115],
	["rock1", 648, 299],
	["rock1", 653, 431],
	["rock1", 735, 530],
	["rock1", 777, 220],
	["rock1", 808, 380],
	["stump", 360, 569],
	["stump", 750, 150],
	["tree0", 60, 627],
	["tree0", 70, 539],
	["tree0", 75, 147],
	["tree0", 83, 206],
	["tree0", 95, 105],
	["tree0", 132, 529],
	["tree0", 192, 210],
	["tree0", 258, 615],
	["tree0", 267, 150],
	["tree0", 269, 654],
	["tree0", 273, 528],
	["tree0", 301, 155],
	["tree0", 316, 135],
	["tree0", 504, 264],
	["tree0", 533, 97],
	["tree0", 554, 222],
	["tree0", 616, 620],
	["tree0", 633, 647],
	["tree0", 699, 606],
	["tree1", 46, 114],
	["tree1", 55, 87],
	["tree1", 66, 572],
	["tree1", 160, 502],
	["tree1", 181, 524],
	["tree1", 187, 604],
	["tree1", 205, 625],
	["tree1", 218, 510],
	["tree1", 232, 563],
	["tree1", 284, 181],
	["tree1", 322, 317],
	["tree1", 541, 138],
	["tree1", 558, 594],
	["tree1", 560, 299],
	["tree1", 571, 624],
	["tree1", 575, 187],
	["tree1", 582, 252],
	["tree1", 588, 346],
	["tree1", 603, 283],
	["tree1", 641, 93],
	["tree1", 763, 77],
	["tree1", 797, 600],
	["tree2", 47, 278],
	["tree2", 60, 254],
	["tree2", 70, 181],
	["tree2", 88, 608],
	["tree2", 120, 85],
	["tree2", 144, 555],
	["tree2", 156, 651],
	["tree2", 172, 578],
	["tree2", 223, 91],
	["tree2", 231, 263],
	["tree2", 257, 228],
	["tree2", 292, 224],
	["tree2", 307, 291],
	["tree2", 499, 125],
	["tree2", 503, 85],
	["tree2", 537, 264],
	["tree2", 588, 563],
	["tree2", 707, 633],
	["tree2", 718, 83],
	["tree2", 731, 601],
	["tree2", 790, 133],
	["tree_dead", 328, 336],
	["tree_dead", 648, 185],
]
## Ground corners that are not undergrowth, as [row, first, last].
const FOREST_CLEAR := [
	[0, 24, 28], [1, 24, 28], [2, 24, 28], [3, 24, 28], [4, 24, 28], [5, 24, 28], [6, 24, 28],
	[7, 24, 29], [8, 23, 31], [9, 22, 31], [10, 22, 31], [11, 23, 30], [12, 24, 28], [13, 24, 28],
	[14, 24, 28], [15, 24, 28], [16, 24, 28], [17, 24, 28], [18, 23, 29], [19, 20, 32], [20, 19, 32],
	[21, 18, 34], [22, 16, 38], [23, 17, 40], [24, 17, 40], [25, 18, 40], [26, 20, 28], [27, 20, 28],
	[28, 23, 28], [29, 24, 28], [30, 24, 28], [31, 24, 28], [32, 24, 28], [33, 23, 28], [34, 21, 31],
	[35, 20, 32], [36, 20, 32], [37, 21, 33], [38, 22, 32], [39, 23, 29], [40, 24, 28], [41, 24, 28], [42, 24, 28],
	[15, 7, 10], [16, 4, 12], [17, 3, 17], [18, 3, 19], [19, 2, 19], [20, 2, 19], [21, 2, 18],
	[22, 2, 16], [23, 3, 17], [24, 4, 13], [25, 5, 11],
	[25, 29, 35], [26, 29, 35], [27, 29, 35], [28, 29, 35], [29, 29, 35],
	[6, 41, 46], [7, 39, 48], [8, 38, 49], [9, 38, 49], [10, 38, 49], [11, 39, 48], [12, 41, 47],
	[13, 41, 46], [14, 41, 46], [15, 41, 46], [16, 41, 46], [17, 41, 46], [18, 41, 46], [19, 41, 47],
	[20, 39, 49], [21, 38, 50], [22, 38, 50], [23, 38, 50], [24, 38, 50], [25, 38, 50], [26, 37, 50],
	[27, 37, 50], [28, 38, 50], [29, 38, 49], [30, 39, 48],
]
const FOREST_PATH := [
	[18, 10, 14], [19, 7, 15], [20, 7, 11], [20, 14, 17], [21, 16, 22], [22, 17, 30], [23, 21, 38],
	[24, 29, 43], [25, 38, 43], [21, 42, 44], [22, 42, 43], [23, 42, 43], [16, 43, 44], [17, 43, 44],
	[18, 43, 44], [19, 43, 44], [20, 43, 44], [8, 42, 42], [9, 42, 43], [10, 42, 43], [11, 42, 43],
	[12, 42, 44], [13, 43, 44], [14, 43, 44], [15, 43, 44], [32, 24, 26], [33, 24, 26], [34, 24, 25],
	[35, 24, 25], [36, 24, 25], [37, 24, 25], [38, 24, 26], [39, 24, 26],
]
const FOREST_WATER := [[23, 5, 6], [24, 5, 5], [26, 31, 33], [27, 30, 34], [28, 31, 33]]

const SHRINE_PROPS := [
	["fern", 120, 486],
	["fern", 248, 636],
	["fern", 488, 201],
	["fern", 552, 489],
	["mushroom", 209, 169],
	["mushroom", 433, 633],
	["mushroom", 513, 371],
	["pillar", 123, 361],
	["pillar", 123, 467],
	["pillar", 481, 182],
	["pillar", 542, 350],
	["pillar_broken", 193, 208],
	["pillar_broken", 542, 473],
	["rock0", 478, 489],
	["rock1", 145, 473],
	["rock1", 219, 201],
	["roots", 190, 153],
	["roots", 494, 118],
	["roots", 520, 358],
]
## Shrine floor and walls in tiles: x, y, width, height.
const SHRINE_FLOOR: Array[Rect2i] = [
	Rect2i(10, 4, 22, 9), Rect2i(18, 13, 6, 5), Rect2i(6, 18, 30, 13), Rect2i(18, 31, 6, 3), Rect2i(14, 34, 14, 6),
]
const SHRINE_WALLS: Array[Rect2i] = [
	Rect2i(10, 1, 22, 3), Rect2i(6, 15, 12, 3), Rect2i(24, 15, 12, 3), Rect2i(14, 31, 4, 3), Rect2i(24, 31, 4, 3),
]

var terrain: TileSet
var interior: TileSet


func _ready() -> void:
	if not "--overwrite" in OS.get_cmdline_user_args():
		print("Nothing done. Add -- --overwrite to rebuild the scenes.")
		get_tree().quit()
		return
	terrain = _build_terrain()
	interior = _build_interior_tiles()
	_build_player()
	_build_ui()
	_build_enemy()
	_build_village()
	_build_forest()
	_build_shrine()
	_build_ending()
	_build_eli_house()
	_build_bakery()
	_build_elder_house()
	_build_workshop()
	print("Scenes built.")
	get_tree().quit()


# --- Helpers ---

func _save(root: Node, path: String) -> void:
	_own(root, root)
	var packed := PackedScene.new()
	assert(packed.pack(root) == OK)
	assert(ResourceSaver.save(packed, path) == OK)
	root.free()


func _own(node: Node, root: Node) -> void:
	for child in node.get_children():
		child.owner = root
		if child.scene_file_path.is_empty():
			_own(child, root)


func _add(parent: Node, child: Node, node_name: String, at := Vector2.ZERO) -> Node:
	child.name = node_name
	if child is Node2D:
		child.position = at
	parent.add_child(child, true)
	return child


## A sprite whose origin is at its feet, so Y sorting works.
func _sprite(texture: String, columns := 1, rows := 1) -> Sprite2D:
	var sprite := Sprite2D.new()
	sprite.texture = load(SPRITES + texture + ".png")
	sprite.hframes = columns
	sprite.vframes = rows
	sprite.centered = false
	var size := sprite.texture.get_size() / Vector2(columns, rows)
	sprite.offset = Vector2(-floorf(size.x / 2), -size.y)
	return sprite


func _box(size: Vector2, center := Vector2.ZERO) -> CollisionShape2D:
	var shape := CollisionShape2D.new()
	shape.shape = RectangleShape2D.new()
	shape.shape.size = size
	shape.position = center
	return shape


func _shadow(width: float) -> Sprite2D:
	var shadow := Sprite2D.new()
	shadow.texture = load(SPRITES + "Effects/shadow.png")
	shadow.scale = Vector2(width / 32.0, clampf(width / 32.0, 0.6, 1.4))
	shadow.position = Vector2(3, -2)
	return shadow


func _prop(parent: Node, texture: String, at: Vector2, solid := Vector2.ZERO, shadow := true) -> Node2D:
	var node: Node2D = StaticBody2D.new() if solid != Vector2.ZERO else Node2D.new()
	_add(parent, node, texture.get_file().to_pascal_case(), at)
	var sprite := _sprite(texture)
	if shadow and solid != Vector2.ZERO:
		_add(node, _shadow(sprite.texture.get_width() * 0.9), "Shadow", Vector2(3, -2))
	_add(node, sprite, "Sprite")
	if solid != Vector2.ZERO:
		_add(node, _box(solid), "Shape", Vector2(0, -solid.y / 2))
	return node


func _use(parent: Node, node_name: String, event: String, at: Vector2, size: Vector2, prompt := 20.0, walk_in := false) -> Interactable:
	var area := Interactable.new()
	area.event = event
	area.walk_in = walk_in
	area.prompt_height = prompt
	area.collision_layer = 2
	area.collision_mask = 4 if walk_in else 0
	_add(parent, area, node_name, at)
	_add(area, _box(size), "Shape")
	return area


func _marker(parent: Node, node_name: String, at: Vector2) -> void:
	_add(parent, Marker2D.new(), node_name, at)


func _light(size: float, energy: float) -> PointLight2D:
	var light := PointLight2D.new()
	light.texture = load(SPRITES + "Effects/light.png")
	light.texture_scale = size / 192.0
	light.color = FLAME
	light.energy = energy
	return light


func _tint(root: Node, color: Color) -> void:
	var tint := CanvasModulate.new()
	tint.color = color
	_add(root, tint, "NightTint")


func _area_root(node_name: String, camera_rect: Rect2i) -> Node2D:
	var root := Node2D.new()
	root.name = node_name
	root.y_sort_enabled = true
	root.set_script(load("res://Scripts/area.gd"))
	root.camera_rect = camera_rect
	return root


func _add_player(root: Node, at: Vector2) -> void:
	_add(root, load("res://Characters/Player.tscn").instantiate(), "Player", at)


# --- Tilesets ---

func _build_terrain() -> TileSet:
	var tiles := TileSet.new()
	tiles.tile_size = Vector2i(16, 16)
	tiles.add_physics_layer()
	tiles.set_physics_layer_collision_layer(0, 1)
	tiles.set_physics_layer_collision_mask(0, 0)
	tiles.add_terrain_set()
	tiles.set_terrain_set_mode(0, TileSet.TERRAIN_MODE_MATCH_CORNERS)
	var names := ["Grass", "Path", "Water", "Undergrowth"]
	var colors := ["336350", "6e5856", "263a62", "1c3440"]
	for i in 4:
		tiles.add_terrain(0)
		tiles.set_terrain_name(0, i, names[i])
		tiles.set_terrain_color(0, i, Color(colors[i]))
	var source := TileSetAtlasSource.new()
	source.texture = load("res://Assets/Tilesets/terrain.png")
	source.texture_region_size = Vector2i(16, 16)
	tiles.add_source(source, 0)
	var corners := [TileSet.CELL_NEIGHBOR_TOP_LEFT_CORNER, TileSet.CELL_NEIGHBOR_TOP_RIGHT_CORNER,
		TileSet.CELL_NEIGHBOR_BOTTOM_LEFT_CORNER, TileSet.CELL_NEIGHBOR_BOTTOM_RIGHT_CORNER]
	var full := PackedVector2Array([Vector2(-8, -8), Vector2(8, -8), Vector2(8, 8), Vector2(-8, 8)])
	for kind in 5:
		for i in 16:
			for edge in ([false] if kind == 0 else [false, true]):
				# Edge tiles are ordered so that bit 0..3 = the four corners.
				var mask: int = i if edge else 15
				var cell := Vector2i(i % 4 + (4 if edge else 0), kind * 4 + i / 4)
				if kind == 4 and edge and cell.y == 19:
					continue
				source.create_tile(cell)
				if kind == 4 or (edge and (i == 0 or i == 15)):
					continue # flagstone, and duplicates of the full tiles
				var data := source.get_tile_data(cell, 0)
				data.terrain_set = 0
				data.terrain = kind
				var count := 0
				for bit in 4:
					var on: bool = mask >> bit & 1
					count += int(on)
					data.set_terrain_peering_bit(corners[bit], kind if on else 0)
				if (kind == 2 and count >= 2) or (kind == 3 and count == 4):
					data.add_collision_polygon(0)
					data.set_collision_polygon_points(0, 0, full)
	assert(ResourceSaver.save(tiles, "res://Assets/Tilesets/terrain.tres") == OK)
	return load("res://Assets/Tilesets/terrain.tres")


func _build_interior_tiles() -> TileSet:
	var tiles := TileSet.new()
	tiles.tile_size = Vector2i(16, 16)
	var source := TileSetAtlasSource.new()
	source.texture = load("res://Assets/Tilesets/interior_tiles.png")
	source.texture_region_size = Vector2i(16, 16)
	tiles.add_source(source, 0)
	for x in 4:
		source.create_tile(Vector2i(x, 0))
	assert(ResourceSaver.save(tiles, "res://Assets/Tilesets/interior.tres") == OK)
	return load("res://Assets/Tilesets/interior.tres")


# --- Player and UI ---

func _build_player() -> void:
	var player := CharacterBody2D.new()
	player.name = "Player"
	player.motion_mode = CharacterBody2D.MOTION_MODE_FLOATING
	player.collision_layer = 4
	player.collision_mask = 1
	player.set_script(load("res://Scripts/player.gd"))
	_add(player, _shadow(20), "Shadow", Vector2(1, -1))
	_add(player, _sprite("Characters/eli_no_lantern", 4, 3), "Sprite")
	_add(player, _box(Vector2(10, 6)), "Shape", Vector2(0, -3))
	var light := _light(230, 0.0)
	_add(player, light, "LanternLight", Vector2(0, -12))
	var reach := Area2D.new()
	reach.collision_layer = 0
	reach.collision_mask = 2
	_add(player, reach, "Reach", Vector2(0, -5))
	var circle := CollisionShape2D.new()
	circle.shape = CircleShape2D.new()
	circle.shape.radius = 13
	_add(reach, circle, "Shape")
	var prompt := Label.new()
	prompt.text = "E"
	prompt.z_index = 20
	prompt.custom_minimum_size = Vector2(14, 0)
	prompt.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	prompt.add_theme_font_size_override("font_size", 9)
	prompt.add_theme_color_override("font_color", Color("ffe08c"))
	prompt.add_theme_stylebox_override("normal", _panel_style(1))
	var glow := CanvasItemMaterial.new()
	glow.light_mode = CanvasItemMaterial.LIGHT_MODE_UNSHADED
	prompt.material = glow
	prompt.visible = false
	_add(player, prompt, "Prompt")
	_add(player, Camera2D.new(), "Camera", Vector2(0, -12))
	_save(player, "res://Characters/Player.tscn")


func _panel_style(border: int) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = Color("12142a")
	style.border_color = Color("b8863c")
	style.set_border_width_all(border)
	return style


func _build_ui() -> void:
	var bag := CanvasLayer.new()
	bag.name = "Inventory"
	bag.layer = 2
	bag.set_script(load("res://Scripts/inventory.gd"))
	var icons := HBoxContainer.new()
	icons.position = Vector2(6, 4)
	_add(bag, icons, "Icons")
	var flames := HBoxContainer.new()
	flames.position = Vector2(396, 6)
	flames.size = Vector2(78, 20)
	flames.alignment = BoxContainer.ALIGNMENT_END
	_add(bag, flames, "Flames")
	_save(bag, "res://UI/Inventory.tscn")

	var box := CanvasLayer.new()
	box.name = "DialogueBox"
	box.layer = 10
	box.set_script(load("res://Scripts/dialogue.gd"))
	var panel := Panel.new()
	panel.position = Vector2(20, 196)
	panel.size = Vector2(440, 64)
	panel.add_theme_stylebox_override("panel", _panel_style(1))
	_add(box, panel, "Panel")
	var portrait := TextureRect.new()
	portrait.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	portrait.position = Vector2(8, 8)
	portrait.size = Vector2(48, 48)
	_add(panel, portrait, "Portrait")
	for node_name in ["Speaker", "Text", "Arrow"]:
		var label := Label.new()
		label.add_theme_font_size_override("font_size", 12)
		_add(panel, label, node_name)
	panel.get_node("Speaker").position = Vector2(72, 6)
	panel.get_node("Speaker").add_theme_color_override("font_color", Color("ffe08c"))
	panel.get_node("Text").autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	panel.get_node("Text").add_theme_constant_override("line_spacing", 0)
	panel.get_node("Arrow").text = "▼"
	panel.get_node("Arrow").position = Vector2(422, 45)
	panel.get_node("Arrow").add_theme_font_size_override("font_size", 8)
	panel.get_node("Arrow").add_theme_color_override("font_color", Color("ffe08c"))
	var choices := VBoxContainer.new()
	choices.position = Vector2(150, 150)
	choices.size = Vector2(180, 0)
	_add(box, choices, "Choices")
	_save(box, "res://UI/DialogueBox.tscn")
	_build_touch_controls()

	var menu := Control.new()
	menu.name = "MainMenu"
	menu.set_anchors_preset(Control.PRESET_FULL_RECT)
	menu.set_script(load("res://Scripts/main_menu.gd"))
	var back := ColorRect.new()
	back.color = Color("12142a")
	back.set_anchors_preset(Control.PRESET_FULL_RECT)
	_add(menu, back, "Background")
	var lantern := TextureRect.new()
	lantern.texture = load(SPRITES + "Props/lantern_dark.png")
	lantern.position = Vector2(90, 84)
	_add(menu, lantern, "Lantern")
	var title := Label.new()
	title.text = "The Last Light"
	title.position = Vector2(200, 70)
	title.add_theme_font_size_override("font_size", 28)
	title.add_theme_color_override("font_color", Color("e8bc58"))
	_add(menu, title, "Title")
	var buttons := VBoxContainer.new()
	buttons.position = Vector2(200, 124)
	buttons.size = Vector2(120, 0)
	_add(menu, buttons, "Buttons")
	for entry in [["Continue", "Continue"], ["NewGame", "New game"], ["Quit", "Quit"]]:
		var button := Button.new()
		button.text = entry[1]
		button.add_theme_font_size_override("font_size", 12)
		_add(buttons, button, entry[0])
	_save(menu, "res://Scenes/MainMenu.tscn")


func _build_touch_controls() -> void:
	var touch := CanvasLayer.new()
	touch.name = "TouchControls"
	touch.layer = 3
	touch.visible = false
	touch.set_script(load("res://Scripts/touch_controls.gd"))
	var stick := _add(touch, Node2D.new(), "Stick", Vector2(62, 208)) as Node2D
	_add(stick, _disc(34, 0.18), "Base")
	_add(stick, _disc(15, 0.45), "Knob")
	for b in [["Use", "USE", Vector2(434, 188)], ["Cover", "COVER", Vector2(380, 230)]]:
		var button := _add(touch, Node2D.new(), b[0], b[2]) as Node2D
		_add(button, _disc(24, 0.35), "Disc")
		var label := Label.new()
		label.text = b[1]
		label.add_theme_font_size_override("font_size", 10)
		label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		label.position = Vector2(-24, -12)
		label.size = Vector2(48, 24)
		_add(button, label, "Label")
	_save(touch, "res://UI/TouchControls.tscn")


func _disc(radius: float, alpha: float) -> Polygon2D:
	var disc := Polygon2D.new()
	var points := PackedVector2Array()
	for i in 32:
		points.append(Vector2.from_angle(TAU * i / 32) * radius)
	disc.polygon = points
	disc.color = Color(0.72, 0.77, 0.9, alpha)
	return disc


# --- Village ---

func _village_base(root: Node2D) -> Node2D:
	var ground := TileMapLayer.new()
	ground.tile_set = terrain
	ground.z_index = -1
	_add(root, ground, "Ground")
	_paint_village(ground)

	var props := Node2D.new()
	props.y_sort_enabled = true
	_add(root, props, "Props")
	for p in VILLAGE_PROPS:
		_prop(props, "Props/" + p[0], Vector2(p[1], p[2]), SOLID.get(p[0], Vector2.ZERO))
	_plant_border(props)

	for house in [
		["Eli", "house_red", Vector2(152, 448), "door_eli"],
		["Elder", "house_blue", Vector2(168, 224), "door_elder"],
		["Bakery", "house_bakery", Vector2(584, 224), "door_bakery"],
		["Workshop", "house_shop", Vector2(600, 448), "door_workshop"],
	]:
		var body := _prop(props, "Props/" + house[1], house[2], Vector2(96, 56), false)
		_use(body, "Door", house[3], Vector2(0, 2), Vector2(20, 12), 44)
		_marker(root, "From" + house[0], house[2] + Vector2(0, 14))

	var lantern := _prop(props, "Props/lantern_dark", Vector2(376, 310), Vector2(50, 20))
	_use(lantern, "Look", "great_lantern", Vector2(0, -8), Vector2(56, 32), 60)

	var gate := _add(props, StaticBody2D.new(), "ForestGate", Vector2(376, 96)) as StaticBody2D
	gate.set_script(load("res://Scripts/gate.gd"))
	_add(gate, _sprite("Props/gate_closed"), "Sprite")
	_add(gate, _box(Vector2(20, 12)), "LeftPillar", Vector2(-28, -6))
	_add(gate, _box(Vector2(20, 12)), "RightPillar", Vector2(28, -6))
	_add(gate, _box(Vector2(36, 10)), "Doors", Vector2(0, -6))
	var lock := _use(gate, "Lock", "gate", Vector2(0, 2), Vector2(36, 12), 40)
	lock.gone_when_flag = "gate_open"

	_use(props, "ReadSign", "sign", Vector2(449, 128), Vector2(28, 16), 36)
	return props


func _build_village() -> void:
	var root := _area_root("Village", Rect2i(0, 0, MAP.x * 16, MAP.y * 16))
	_village_base(root)
	_shade(root, "ShadeBaker", "shade_baker", "shade_bakery", Vector2(525, 269))
	_shade(root, "ShadeChild", "shade_child", "shade_pond", Vector2(465, 463))
	_shade(root, "ShadeElder", "shade_elder", "shade_gate", Vector2(312, 139))

	# Edges of the map, and the sides of the road behind the gate.
	var walls := _outer_walls(root, Vector2(MAP * 16))
	_add(walls, _box(Vector2(10, 90)), "RoadLeft", Vector2(343, 45))
	_add(walls, _box(Vector2(10, 90)), "RoadRight", Vector2(409, 45))
	_use(root, "ToForest", "to_forest", Vector2(376, 14), Vector2(56, 12), 20, true)

	_marker(root, "Start", Vector2(152, 462))
	_marker(root, "FromForest", Vector2(376, 44))
	_tint(root, NIGHT)
	_add_player(root, Vector2(152, 462))
	_save(root, "res://Scenes/Village.tscn")


func _paint_village(ground: TileMapLayer) -> void:
	var corner := {}
	for y in MAP.y + 1:
		for x in MAP.x + 1:
			var road := x >= 20 and x <= 27
			if (y <= 2 and not road) or y >= 32 or x <= 2 or x >= 44 or (y == 31 and x >= 6 and x <= 20):
				corner[Vector2i(x, y)] = 3
	for row in PATH:
		for x in range(row[1], row[2] + 1):
			corner[Vector2i(x, row[0])] = 1
	for row in POND:
		for x in range(row[1], row[2] + 1):
			corner[Vector2i(x, row[0])] = 2
	_paint(ground, corner, MAP)


## Corner values: 0 grass, 1 path, 2 water, 3 undergrowth.
func _paint(ground: TileMapLayer, corner: Dictionary, size: Vector2i) -> void:
	for y in size.y:
		for x in size.x:
			var kind := 0
			var mask := 0
			var at := [Vector2i(x, y), Vector2i(x + 1, y), Vector2i(x, y + 1), Vector2i(x + 1, y + 1)]
			# There are no tiles for path meeting water, so path wins.
			for point in at:
				var here: int = corner.get(point, 0)
				if here and (kind == 0 or here < kind):
					kind = here
			for bit in 4:
				if kind and corner.get(at[bit], 0) == kind:
					mask |= 1 << bit
			var tile := Vector2i(x % 4, kind * 4 + y % 4)
			if mask != 0 and mask != 15:
				tile = Vector2i(4 + mask % 4, kind * 4 + mask / 4)
			ground.set_cell(Vector2i(x, y), 0, tile)


## The forest wall around the village.
func _plant_border(props: Node) -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = 31
	var kinds := ["tree0", "tree1", "tree2", "pine0", "pine1"]
	var spots: Array[Vector2] = []
	for x in range(8, 736, 30):
		if x < 318 or x > 434:
			spots.append(Vector2(x, 24))
			spots.append(Vector2(x + 14, 42))
		spots.append(Vector2(x, 588))
		spots.append(Vector2(x + 15, 604))
	for y in range(70, 580, 34):
		spots.append(Vector2(2, y))
		spots.append(Vector2(18, y + 16))
		spots.append(Vector2(734, y))
		spots.append(Vector2(718, y + 16))
	for spot in spots:
		var kind: String = kinds[rng.randi() % kinds.size()]
		var jitter := Vector2(rng.randi_range(-4, 4), rng.randi_range(-4, 4))
		_prop(props, "Props/" + kind, spot + jitter, SOLID[kind])
	for spot in [Vector2(336, 30), Vector2(332, 58), Vector2(416, 30), Vector2(420, 58)]:
		_prop(props, "Props/bush%d" % (rng.randi() % 2), spot, SOLID.bush0)


func _shade(root: Node, node_name: String, texture: String, event: String, at: Vector2) -> Node2D:
	var shade := StaticBody2D.new()
	shade.set_script(load("res://Scripts/idle_shade.gd"))
	_add(root, shade, node_name, at)
	_add(shade, _shadow(22), "Shadow", Vector2(2, 0))
	_add(shade, _looping("Characters/" + texture, 3.0), "Body")
	var eyes := _sprite("Characters/%s_eyes" % texture, 4)
	eyes.material = _glow()
	_add(shade, eyes, "Eyes")
	_add(shade, _box(Vector2(14, 6)), "Shape", Vector2(0, -3))
	if event:
		_use(shade, "Look", event, Vector2(0, -6), Vector2(26, 24), 32)
	return shade


func _glow() -> CanvasItemMaterial:
	var glow := CanvasItemMaterial.new()
	glow.light_mode = CanvasItemMaterial.LIGHT_MODE_UNSHADED
	return glow


func _looping(texture: String, speed: float) -> Sprite2D:
	var sprite := _sprite(texture, 4)
	sprite.set_script(load("res://Scripts/sprite_loop.gd"))
	sprite.frames_per_second = speed
	return sprite


func _outer_walls(root: Node, size: Vector2) -> StaticBody2D:
	var walls := _add(root, StaticBody2D.new(), "Walls") as StaticBody2D
	_add(walls, _box(Vector2(16, size.y)), "Left", Vector2(-8, size.y / 2))
	_add(walls, _box(Vector2(16, size.y)), "Right", Vector2(size.x + 8, size.y / 2))
	_add(walls, _box(Vector2(size.x, 16)), "Top", Vector2(size.x / 2, -8))
	_add(walls, _box(Vector2(size.x, 16)), "Bottom", Vector2(size.x / 2, size.y + 8))
	return walls


# --- Flames, spirit, moving Shades ---

func _colored_light(size: float, energy: float, color: Color) -> PointLight2D:
	var light := _light(size, energy)
	light.color = color
	return light


func _flame(root: Node, item: String, at: Vector2, color: Color) -> void:
	var flame := _use(root, item.to_pascal_case(), item, at, Vector2(28, 24), 44)
	flame.gone_when_flag = "got_" + item
	_add(flame, _shadow(24), "Shadow")
	var sprite := _looping("Items/" + item, 8.0)
	sprite.material = _glow()
	_add(flame, sprite, "Sprite")
	_add(flame, _colored_light(170, 1.0, color), "Light", Vector2(0, -16))


func _spirit(parent: Node, at: Vector2, event := "") -> Interactable:
	var spirit := _use(parent, "Spirit", event, at, Vector2(28, 24), 36)
	_add(spirit, _shadow(18), "Shadow", Vector2(4, 0))
	var sprite := _looping("Characters/spirit", 5.0)
	sprite.material = _glow()
	_add(spirit, sprite, "Sprite")
	_add(spirit, _colored_light(190, 0.9, Color("84d8bc")), "Light", Vector2(0, -16))
	return spirit


func _build_enemy() -> void:
	var enemy := Node2D.new()
	enemy.name = "Enemy"
	enemy.set_script(load("res://Scripts/enemy.gd"))
	_add(enemy, _shadow(22), "Shadow", Vector2(2, 0))
	_add(enemy, _looping("Characters/shade_baker", 4.0), "Body")
	var eyes := _sprite("Characters/shade_baker_eyes", 4)
	eyes.material = _glow()
	_add(enemy, eyes, "Eyes")
	_save(enemy, "res://Characters/Enemy.tscn")


func _enemy(root: Node, node_name: String, who: String, at: Vector2, patrol: Vector2) -> void:
	var enemy: Node2D = load("res://Characters/Enemy.tscn").instantiate()
	enemy.patrol = patrol
	_add(root, enemy, node_name, at)
	root.set_editable_instance(enemy, true)
	enemy.get_node("Body").texture = load(SPRITES + "Characters/shade_%s.png" % who)
	enemy.get_node("Eyes").texture = load(SPRITES + "Characters/shade_%s_eyes.png" % who)


# --- Forest ---

func _build_forest() -> void:
	var size := Vector2(FOREST_MAP * 16)
	var root := _area_root("Forest", Rect2i(Vector2i.ZERO, FOREST_MAP * 16))
	root.enter_event = "forest_enter"
	root.enter_flag = "forest_entered"
	var ground := TileMapLayer.new()
	ground.tile_set = terrain
	ground.z_index = -1
	_add(root, ground, "Ground")
	var corner := {}
	for y in FOREST_MAP.y + 1:
		for x in FOREST_MAP.x + 1:
			corner[Vector2i(x, y)] = 3
	for layer in [[FOREST_CLEAR, 0], [FOREST_PATH, 1], [FOREST_WATER, 2]]:
		for row in layer[0]:
			for x in range(row[1], row[2] + 1):
				corner[Vector2i(x, row[0])] = layer[1]
	for y in FOREST_MAP.y + 1:
		if y < 32 or y > 39:
			corner[Vector2i(25, y)] = 1
			corner[Vector2i(26, y)] = 1
	_paint(ground, corner, FOREST_MAP)

	var props := Node2D.new()
	props.y_sort_enabled = true
	_add(root, props, "Props")
	for p in FOREST_PROPS:
		_prop(props, "Props/" + p[0], Vector2(p[1], p[2]), SOLID.get(p[0], Vector2.ZERO))
	var tablet := _prop(props, "Props/tablet", Vector2(676, 350), Vector2(42, 12))
	_use(tablet, "Read", "tablet", Vector2(0, -4), Vector2(46, 26), 48)

	for s in [["bud", Vector2(760, 480)], ["leaf", Vector2(632, 384)], ["acorn", Vector2(766, 384)], ["snow", Vector2(638, 480)]]:
		var stone := _prop(props, "Props/stone_" + s[0], s[1], Vector2(26, 12))
		stone.set_script(load("res://Scripts/stone.gd"))
		stone.season = s[0]
		_add(stone, _colored_light(110, 0.8, Color("84d8bc")), "Light", Vector2(0, -28))
		_use(stone, "Touch", "stone_" + s[0], Vector2(0, -5), Vector2(34, 28), 62)

	_barrier(root, "NorthBrambles", "Props/brambles", Vector2(414, 249), Vector2(110, 24), "brambles_open", "brambles")
	_barrier(root, "AlcoveBrambles", "Props/brambles", Vector2(702, 262), Vector2(124, 24), "stones_solved", "brambles")
	_flame(root, "flame_voice", Vector2(104, 326), Color("5c9cff"))
	_flame(root, "flame_memory", Vector2(696, 144), Color("ff8a3c"))
	_spirit(root, Vector2(424, 352), "spirit")
	_enemy(root, "ShadeEntrance", "child", Vector2(413, 525), Vector2(0, 26))
	_enemy(root, "ShadeWest", "baker", Vector2(241, 345), Vector2(34, 8))
	_enemy(root, "ShadeEast", "elder", Vector2(528, 392), Vector2(26, 0))
	_enemy(root, "ShadeNorth", "grandmother", Vector2(424, 146), Vector2(0, 34))
	_use(root, "SeeShade", "shade_seen", Vector2(408, 606), Vector2(200, 8), 20, true).gone_when_flag = "shade_seen"
	_use(root, "ToVillage", "forest_to_village", Vector2(416, 664), Vector2(96, 10), 20, true)
	_use(root, "ToShrine", "to_shrine", Vector2(416, 10), Vector2(96, 10), 20, true)

	_outer_walls(root, size)
	_marker(root, "Start", Vector2(408, 636))
	_marker(root, "FromShrine", Vector2(416, 34))
	_marker(root, "SafeVoice", Vector2(104, 340))
	_marker(root, "SafeMemory", Vector2(696, 160))
	_tint(root, NIGHT)
	_add_player(root, Vector2(408, 636))
	_save(root, "res://Scenes/Forest.tscn")


func _barrier(root: Node, node_name: String, texture: String, at: Vector2, solid: Vector2, flag: String, event: String) -> Node2D:
	var barrier := _prop(root, texture, at, solid)
	barrier.name = node_name
	barrier.set_script(load("res://Scripts/barrier.gd"))
	barrier.opens_with_flag = flag
	_use(barrier, "Look", event, Vector2(0, -solid.y / 2), solid + Vector2(0, 14), 40).gone_when_flag = flag
	return barrier


# --- Shrine ---

func _build_shrine() -> void:
	var map := Vector2i(42, 40)
	var root := _area_root("Shrine", Rect2i(Vector2i.ZERO, map * 16))
	root.enter_event = "shrine_enter"
	root.enter_flag = "shrine_entered"
	var ground := TileMapLayer.new()
	ground.tile_set = terrain
	ground.z_index = -2
	_add(root, ground, "Ground")
	var floor_cells := {}
	for rect in SHRINE_FLOOR:
		for y in range(rect.position.y, rect.end.y):
			for x in range(rect.position.x, rect.end.x):
				floor_cells[Vector2i(x, y)] = true
				ground.set_cell(Vector2i(x, y), 0, Vector2i(x % 4, 16 + y % 4))
	for rect in SHRINE_WALLS:
		for y in rect.size.y:
			for x in range(rect.position.x, rect.end.x):
				ground.set_cell(Vector2i(x, rect.position.y + y), 0, Vector2i(4 + x % 4, 16 + y))
	# Everything that is not floor is solid, one box per run of tiles.
	var walls := _outer_walls(root, Vector2(map * 16))
	for y in map.y:
		var start := 0
		for x in map.x + 1:
			if x == map.x or floor_cells.has(Vector2i(x, y)):
				if x > start:
					_add(walls, _box(Vector2((x - start) * 16, 16)), "Row", Vector2((x + start) * 8, y * 16 + 8))
				start = x + 1

	for p in SHRINE_PROPS:
		_prop(root, "Props/" + p[0], Vector2(p[1], p[2]), SOLID.get(p[0], Vector2.ZERO))
	var altar := _prop(root, "Props/altar", Vector2(336, 128), Vector2(62, 24))
	_use(altar, "Choose", "altar", Vector2(0, 0), Vector2(62, 20), 78).needs_flag = "got_flame_name"
	for i in 3:
		var at := Vector2([184, 254, 462][i], 281)
		_prop(root, "Props/mural%d" % i, at).z_index = -1
		_use(root, "Carving%d" % (i + 1), "carving_%d" % (i + 1), at + Vector2(0, 12), Vector2(50, 16), 22)

	var seal := _barrier(root, "Seal", "Props/seal", Vector2(336, 288), Vector2(96, 30), "seal_open", "seal")
	seal.get_node("Shadow").free()
	var mark := Area2D.new()
	mark.collision_layer = 0
	mark.collision_mask = 4
	mark.z_index = -1
	mark.set_script(load("res://Scripts/seal.gd"))
	_add(root, mark, "SealMark", Vector2(336, 327))
	_add(mark, _box(Vector2(48, 34)), "Shape")
	var glyph := Sprite2D.new()
	glyph.texture = load(SPRITES + "Props/glyph.png")
	glyph.material = _glow()
	glyph.modulate.a = 0.0
	_add(mark, glyph, "Glyph")

	var who := ["elder", "child", "baker", "elder", "baker", "child", "elder", "baker"]
	for i in 8:
		var at := Vector2([216, 270, 401, 456][i % 4], 388 if i < 4 else 439)
		_shade(root, "Shade%d" % (i + 1), "shade_" + who[i], "", at).watches = true
	var maren := _shade(root, "Maren", "shade_grandmother", "", Vector2(270, 155))
	maren.watches = true
	maren.get_node("Shape").free() # she walks to Eli, so she must not push him
	_flame(root, "flame_name", Vector2(336, 169), Color("7cf08c"))
	_spirit(root, Vector2(408, 154)).needs_flag = "got_flame_name"
	root.get_node("Spirit").collision_layer = 0
	_use(root, "ToForest", "shrine_to_forest", Vector2(336, 632), Vector2(224, 14), 20, true)

	_marker(root, "Start", Vector2(336, 610))
	_marker(root, "SafeName", Vector2(336, 184))
	_tint(root, Color("4a5588"))
	_add_player(root, Vector2(336, 610))
	_save(root, "res://Scenes/Shrine.tscn")


# --- Endings ---

func _build_ending() -> void:
	var root := Node2D.new()
	root.name = "Ending"
	root.y_sort_enabled = true
	root.set_script(load("res://Scripts/ending.gd"))
	_village_base(root)
	var people := Node2D.new()
	people.y_sort_enabled = true
	_add(root, people, "Villagers")
	for p in [["Gran", "grandmother", Vector2(305, 358)], ["Elder", "elder", Vector2(433, 352)],
			["Baker", "baker", Vector2(484, 313)], ["Child", "child", Vector2(462, 377)]]:
		var person := _add(people, Node2D.new(), p[0], p[2]) as Node2D
		_add(person, _shadow(20), "Shadow", Vector2(2, 0))
		_add(person, _looping("Characters/shade_" + p[1], 3.0), "Shade")
		_add(person, _sprite("Characters/" + p[1], 4, 3), "Person")
	var eli := _add(root, Node2D.new(), "Eli", Vector2(337, 361)) as Node2D
	_add(eli, _shadow(20), "Shadow", Vector2(2, 0))
	_add(eli, _sprite("Characters/eli", 4, 3), "Sprite")
	_add(eli, _light(150, 0.5), "Light", Vector2(0, -12))

	var restored := _add(root, Node2D.new(), "Restored") as Node2D
	_add(restored, _light(620, 1.3), "GreatLight", Vector2(376, 240))
	var freed := Node2D.new()
	freed.y_sort_enabled = true
	_add(root, freed, "Freed")
	for at in [Vector2(302, 281), Vector2(446, 283), Vector2(494, 295), Vector2(264, 313), Vector2(254, 377), Vector2(416, 391), Vector2(401, 168)]:
		_prop(freed, "Props/sapling", at)
	for at in [Vector2(328, 292), Vector2(545, 290)]:
		_prop(freed, "Props/fern", at)
	_prop(freed, "Props/tree2", Vector2(235, 341))
	_prop(freed, "Props/tree0", Vector2(529, 392))
	_spirit(freed, Vector2(379, 186))
	var camera := Camera2D.new()
	_add(root, camera, "Camera", Vector2(376, 300))
	_tint(root, NIGHT)
	_save(root, "res://Scenes/Ending.tscn")


# --- House interiors: a 12 by 9 tile room in the middle of one screen ---

const ROOM := Rect2(144, 64, 192, 144)

func _room(node_name: String, exit_event: String) -> Node2D:
	var root := _area_root(node_name, Rect2i(0, 0, 480, 270))
	var black := ColorRect.new()
	black.color = Color("07080f")
	black.size = Vector2(480, 270)
	black.z_index = -3
	_add(root, black, "Outside")
	var ground := TileMapLayer.new()
	ground.tile_set = interior
	ground.z_index = -2
	_add(root, ground, "Ground")
	for y in 9:
		for x in 12:
			var tile := Vector2i((x + y) % 2, 0) if y >= 2 else Vector2i(2 + y, 0)
			ground.set_cell(Vector2i(9 + x, 4 + y), 0, tile)
	var walls := _add(root, StaticBody2D.new(), "Walls") as StaticBody2D
	var middle := ROOM.get_center()
	_add(walls, _box(Vector2(192, 32)), "Top", Vector2(middle.x, ROOM.position.y + 16))
	_add(walls, _box(Vector2(192, 16)), "Bottom", Vector2(middle.x, ROOM.end.y + 8))
	_add(walls, _box(Vector2(16, 144)), "Left", Vector2(ROOM.position.x - 8, middle.y))
	_add(walls, _box(Vector2(16, 144)), "Right", Vector2(ROOM.end.x + 8, middle.y))
	_flat(root, "doormat", Vector2(240, 208))
	_use(root, "Exit", exit_event, Vector2(240, 205), Vector2(24, 4), 20, true)
	_marker(root, "Start", Vector2(240, 190))
	_marker(root, "Door", Vector2(240, 190))
	_tint(root, Color("4c5488"))
	return root


## Something that lies on the floor or hangs on the wall, drawn under Eli.
func _flat(root: Node, texture: String, at: Vector2) -> Node2D:
	var node := _prop(root, "Interior/" + texture, at)
	node.z_index = -1
	return node


func _furniture(root: Node, texture: String, at: Vector2, solid: Vector2, event := "") -> Node2D:
	var node := _prop(root, "Interior/" + texture, at, solid, false)
	if event:
		_use(node, "Look", event, Vector2(0, -solid.y / 2), solid + Vector2(6, 10), node.get_node("Sprite").texture.get_height())
	return node


func _build_eli_house() -> void:
	var root := _room("EliHouse", "exit_eli")
	_flat(root, "rug", Vector2(240, 168))
	_flat(root, "window", Vector2(240, 90))
	_furniture(root, "bed", Vector2(166, 138), Vector2(32, 38))
	var stand := _furniture(root, "nightstand", Vector2(196, 116), Vector2(22, 14))
	var lantern := _use(stand, "Lantern", "lantern", Vector2(0, -7), Vector2(28, 24), 50)
	lantern.gone_when_flag = "got_lantern"
	_add(lantern, _sprite("Items/lantern"), "Sprite", Vector2(0, -9))
	_add(lantern, _light(260, 1.1), "Light", Vector2(0, -20))
	_furniture(root, "table_note", Vector2(290, 158), Vector2(46, 18), "note")
	_furniture(root, "shelf", Vector2(312, 106), Vector2(36, 12))
	root.get_node("Start").position = Vector2(196, 134)
	_add_player(root, Vector2(196, 134))
	_save(root, "res://Scenes/EliHouse.tscn")


func _build_bakery() -> void:
	var root := _room("Bakery", "exit_bakery")
	_flat(root, "window", Vector2(270, 90))
	var oven := _furniture(root, "oven", Vector2(172, 110), Vector2(40, 16))
	_add(oven, _light(130, 0.7), "Embers", Vector2(0, -10))
	_furniture(root, "table_bread", Vector2(216, 150), Vector2(50, 18), "bread")
	_furniture(root, "flour_sacks", Vector2(308, 122), Vector2(34, 14), "flour")
	_prop(root, "Props/barrel", Vector2(322, 200), SOLID.barrel, false)
	_prop(root, "Props/crate", Vector2(160, 200), SOLID.crate, false)
	_add_player(root, Vector2(240, 190))
	_save(root, "res://Scenes/Bakery.tscn")


func _build_elder_house() -> void:
	var root := _room("ElderHouse", "exit_elder")
	_flat(root, "rug", Vector2(240, 180))
	_flat(root, "window", Vector2(200, 90))
	_furniture(root, "shelf", Vector2(164, 106), Vector2(36, 12))
	_furniture(root, "table_ledger", Vector2(232, 138), Vector2(46, 18), "ledger")
	var hooks := _flat(root, "key_hooks", Vector2(290, 84))
	var key := Interactable.new()
	key.collision_layer = 0
	key.collision_mask = 0
	key.gone_when_flag = "got_workshop_key"
	_add(hooks, key, "Key", Vector2(0, 14))
	_add(key, _sprite("Items/workshop_key"), "Sprite")
	_use(root, "KeyHook", "key_hook", Vector2(290, 98), Vector2(28, 16), 34)
	_furniture(root, "bed", Vector2(318, 152), Vector2(32, 38))
	_add_player(root, Vector2(240, 190))
	_save(root, "res://Scenes/ElderHouse.tscn")


func _build_workshop() -> void:
	var root := _room("Workshop", "exit_workshop")
	_flat(root, "window", Vector2(210, 90))
	_furniture(root, "bench", Vector2(212, 118), Vector2(58, 18), "bench")
	_furniture(root, "shelf", Vector2(316, 106), Vector2(36, 12))
	_prop(root, "Props/crate", Vector2(160, 118), SOLID.crate, false)
	_prop(root, "Props/barrel", Vector2(322, 200), SOLID.barrel, false)
	_flat(root, "floorboard", Vector2(284, 162))
	_use(root, "Floorboard", "floorboard", Vector2(284, 156), Vector2(26, 14), 18)
	_add_player(root, Vector2(240, 190))
	_save(root, "res://Scenes/Workshop.tscn")
