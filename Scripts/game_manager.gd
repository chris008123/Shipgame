extends Node
## Story flags, saving, and moving between scenes.

signal flag_changed(flag: String)

const MENU := "res://Scenes/MainMenu.tscn"
const ENDING := "res://Scenes/Ending.tscn"
const FIRST_SCENE := "res://Scenes/EliHouse.tscn"

var save_path := "user://save.json"
var flags := {}
var scene_path := FIRST_SCENE
var spawn := "Start"
var changing_scene := false

var _curtain: ColorRect


func _ready() -> void:
	var layer := CanvasLayer.new()
	layer.layer = 5 # above the world and inventory, below the dialogue box
	add_child(layer)
	_curtain = ColorRect.new()
	_curtain.color = Color.BLACK
	_curtain.modulate.a = 0.0
	_curtain.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_curtain.set_anchors_preset(Control.PRESET_FULL_RECT)
	layer.add_child(_curtain)


## True while the player should not be able to move or interact.
func is_busy() -> bool:
	return changing_scene or Story.running or DialogueBox.is_open()


func has_flag(flag: String) -> bool:
	return flags.get(flag, false)


func set_flag(flag: String) -> void:
	flags[flag] = true
	flag_changed.emit(flag)


func fade(to_black: bool, seconds := 0.35) -> void:
	var tween := create_tween()
	tween.tween_property(_curtain, "modulate:a", 1.0 if to_black else 0.0, seconds)
	await tween.finished


func set_black(black: bool) -> void:
	_curtain.modulate.a = 1.0 if black else 0.0


## Fade out, load a scene, place Eli at the named Marker2D, fade in and save.
func go_to(path: String, spawn_name := "Start", fade_in := true) -> void:
	if changing_scene:
		return
	changing_scene = true
	await fade(true)
	scene_path = path
	spawn = spawn_name
	var error := get_tree().change_scene_to_file(path)
	if error != OK:
		push_error("Could not load %s" % path)
	else:
		await get_tree().scene_changed
		Sound.play_scene(path)
		if path != MENU and path != ENDING: # Continue returns to before the choice
			save_game()
	if fade_in:
		await fade(false)
	changing_scene = false


func new_game() -> void:
	flags.clear()
	Story.lit_stones.clear()
	Inventory.clear()
	await go_to(FIRST_SCENE, "Start", false)
	Story.play("opening")


## Eli comes back here if a Shade catches him.
func set_safe_point(marker: String) -> void:
	spawn = marker
	save_game()


func has_save() -> bool:
	return not _read_save().is_empty()


func save_game() -> void:
	var file := FileAccess.open(save_path, FileAccess.WRITE)
	if file == null:
		push_error("Could not save: %s" % error_string(FileAccess.get_open_error()))
		return
	file.store_string(JSON.stringify({
		"flags": flags, "items": Inventory.items, "scene": scene_path, "spawn": spawn,
	}))


func continue_game() -> void:
	var data := _read_save()
	if data.is_empty():
		return
	flags = data.flags
	Story.lit_stones.clear()
	Inventory.set_items(data.items)
	if not has_flag("opening_seen"):
		new_game()
		return
	go_to(data.scene, data.spawn)


func _read_save() -> Dictionary:
	if not FileAccess.file_exists(save_path):
		return {}
	var data: Variant = JSON.parse_string(FileAccess.get_file_as_string(save_path))
	if data is Dictionary and data.has_all(["flags", "items", "scene", "spawn"]) \
			and ResourceLoader.exists(data.scene):
		return data
	return {}
