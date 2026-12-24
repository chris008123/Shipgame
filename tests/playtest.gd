extends Node
## Plays the village from a new game to the open gate using real input.
## godot --headless --fixed-fps 60 res://tests/playtest.tscn
## Add  -- --part=NAME  for another part: forest, shrine, edges, touch.
## Without --headless, add  -- --shots  to save pictures in tests/shots.

var failures := 0
var shots := "--shots" in OS.get_cmdline_user_args()


func _ready() -> void:
	var part := "village"
	for argument in OS.get_cmdline_user_args():
		if argument.begins_with("--part="):
			part = argument.trim_prefix("--part=")
	GameManager.save_path = "user://playtest_%s%s.json" % [part, "_shots" if shots else ""]
	DirAccess.remove_absolute(ProjectSettings.globalize_path(GameManager.save_path))
	await get_tree().process_frame
	reparent(get_tree().root) # survive scene changes
	get_tree().current_scene = null
	await call("_" + part)
	DirAccess.remove_absolute(ProjectSettings.globalize_path(GameManager.save_path))
	print("PLAYTEST %s (%d failures)" % ["FAILED" if failures else "PASSED", failures])
	get_tree().quit(1 if failures else 0)


func _village() -> void:
	await GameManager.go_to(GameManager.MENU)
	_check(not GameManager.has_save(), "no save at first")
	await _shot("menu")
	GameManager.new_game()
	await _read_all()
	_check(_scene() == "EliHouse", "new game starts in Eli's house")
	await _shot("eli_house")
	_check(Sound.track == "music_village" and Sound.is_music_playing(), "village music plays")

	await _walk([Vector2(240, 150), Vector2(240, 206)])
	await _read_all()
	_check(_scene() == "EliHouse", "door is blocked without the lantern")
	await _walk([Vector2(240, 176), Vector2(290, 170)])
	await _use("note", "note")
	await _walk([Vector2(240, 176), Vector2(196, 124)])
	await _use("lantern")
	_check(Inventory.has("lantern"), "got the lantern")
	await _shot("eli_house_lantern")
	await _leave("Village")
	await _shot("village_start")

	# Every locked door, before finding its key.
	await _walk([Vector2(210, 462), Vector2(250, 380), Vector2(320, 330), Vector2(376, 322)])
	await _use("great_lantern", "great_lantern")
	await _walk([Vector2(330, 320), Vector2(330, 260), Vector2(168, 260), Vector2(168, 232)])
	await _use("door_elder")
	_check(_scene() == "Village", "elder's house is locked")
	await _walk([Vector2(168, 260), Vector2(330, 260), Vector2(376, 190), Vector2(376, 104)])
	await _use("gate")
	_check(not GameManager.has_flag("gate_open"), "gate is locked")
	await _shot("gate_locked")
	await _walk([Vector2(376, 40)], false)
	_check(_player().position.y > 90, "cannot walk through the closed gate")
	await _walk([Vector2(376, 190), Vector2(420, 320), Vector2(525, 425), Vector2(540, 462), Vector2(600, 456)])
	await _use("door_workshop")
	_check(_scene() == "Village", "workshop is locked")
	await _walk([Vector2(540, 462), Vector2(488, 456)])
	await _use("shade_pond")
	await _shot("pond")

	await _walk([Vector2(540, 462), Vector2(525, 425), Vector2(430, 320), Vector2(430, 280), Vector2(525, 286)])
	await _use("shade_bakery")
	await _walk([Vector2(560, 276), Vector2(584, 232)])
	await _shot("bakery_outside")
	await _use("door_bakery")
	_check(_scene() == "Bakery", "bakery is open")
	await _shot("bakery")
	await _walk([Vector2(216, 158)])
	await _use("bread")
	await _walk([Vector2(308, 132)])
	await _use("flour")
	_check(Inventory.has("elder_key"), "got the elder's key")
	await _use("flour")
	_check(Inventory.items.count("elder_key") == 1, "key is only collected once")
	await _walk([Vector2(240, 170)])
	await _leave("Village")

	await _walk([Vector2(570, 292), Vector2(430, 292), Vector2(330, 260), Vector2(168, 260), Vector2(168, 232)])
	await _use("door_elder")
	_check(_scene() == "ElderHouse", "elder's key works")
	await _shot("elder_house")
	await _walk([Vector2(232, 146)])
	await _use("ledger")
	await _walk([Vector2(280, 146), Vector2(290, 106)])
	await _use("key_hook")
	_check(Inventory.has("workshop_key"), "got the workshop key")
	await _walk([Vector2(280, 160), Vector2(240, 170)])
	await _leave("Village")

	# Quit to the menu and continue: nothing may be lost.
	var before := Inventory.items.duplicate()
	await GameManager.go_to(GameManager.MENU)
	_check(Inventory.items.is_empty(), "menu clears the inventory")
	GameManager.flags.clear()
	GameManager.continue_game()
	await _settle()
	_check(_scene() == "Village" and Inventory.items == before, "continue restores place and items")
	_check(_player().position.distance_to(Vector2(168, 238)) < 4, "continue restores the door Eli used")

	await _walk([Vector2(168, 260), Vector2(330, 260), Vector2(330, 330), Vector2(420, 330), Vector2(525, 425), Vector2(540, 462), Vector2(600, 456)])
	await _use("door_workshop")
	_check(_scene() == "Workshop", "workshop key works")
	await _shot("workshop")
	await _walk([Vector2(240, 140), Vector2(212, 126)])
	await _use("bench")
	await _walk([Vector2(284, 166)])
	await _use("floorboard")
	_check(Inventory.has("gate_key") and Inventory.has("journal"), "got journal and gate key")
	_check(GameManager.has_flag("journal_read"), "journal_read is set")
	await _use("floorboard")
	_check(Inventory.items.size() == 5, "reading again gives nothing new")
	await _walk([Vector2(240, 170)])
	await _leave("Village")

	# Covering the lantern slows Eli down.
	var open_speed := await _speed()
	Input.action_press("cover")
	var covered_speed := await _speed()
	await _shot("covered")
	Input.action_release("cover")
	_check(absf(open_speed - 70) < 2 and absf(covered_speed - 40) < 2, "speeds are 70 and 40 (%.0f, %.0f)" % [open_speed, covered_speed])

	await _walk([Vector2(540, 462), Vector2(525, 425), Vector2(430, 320), Vector2(430, 260), Vector2(376, 190), Vector2(376, 104)])
	await _use("gate")
	_check(GameManager.has_flag("gate_open"), "gate opens with the key")
	await _shot("gate_open")
	await _walk([Vector2(376, 60), Vector2(376, 20)], false)
	await _settle()
	_check(_scene() == "Forest", "the road north leads to the forest")
	await _read_all()
	await _walk([Vector2(416, 668)], false)
	await _settle()
	_check(_scene() == "Village" and _player().position.y < 60, "the forest leads back to the village")


## Push against the world from many places: Eli must stay inside it.
func _edges() -> void:
	Inventory.add("lantern")
	await GameManager.go_to("res://Scenes/Village.tscn", "FromEli")
	var inside := Rect2(24, 30, 688, 484)
	for start in [Vector2(80, 300), Vector2(660, 300), Vector2(80, 490), Vector2(660, 490), Vector2(300, 490), Vector2(80, 80), Vector2(660, 80)]:
		for direction in ["move_left", "move_right", "move_up", "move_down"]:
			_player().position = start
			Input.action_press(direction)
			await _frames(420)
			Input.action_release(direction)
			_check(inside.has_point(_player().position), "from %s %s stays inside (%s)" % [start, direction, _player().position.round()], true)
			if DialogueBox.is_open():
				await _read_all()


func _forest() -> void:
	Inventory.set_items(["lantern", "journal", "gate_key"])
	await GameManager.go_to("res://Scenes/Forest.tscn", "Start")
	await _read_all()
	await _shot("forest_start")
	_check(Sound.track == "music_forest" and Sound.is_music_playing(), "forest music plays")
	await _walk([Vector2(408, 600)], false)
	await _read_all()
	_check(GameManager.has_flag("shade_seen"), "Eli notices the first Shade")

	# Standing in the open gets Eli caught; hiding does not.
	var shade: Node2D = get_tree().current_scene.get_node("ShadeEntrance")
	var limit := 600
	var followed := false
	while not GameManager.is_busy() and limit > 0:
		followed = followed or shade.chasing
		limit -= 1
		await get_tree().physics_frame
	_check(followed, "the Shade follows the light")
	_check(limit > 0, "the Shade catches Eli")
	await _read_all()
	_check(_player().position.distance_to(Vector2(408, 636)) < 4, "Eli wakes at the safe point")
	Input.action_press("cover")
	await _walk([Vector2(408, 560), Vector2(416, 500), Vector2(416, 440)])
	_check(_scene() == "Forest" and _player().position.y < 450, "a covered lantern gets Eli past")
	await _shot("forest_covered")
	Input.action_release("cover")

	await _walk([Vector2(416, 380), Vector2(424, 362)])
	await _use("spirit", "spirit")
	await _walk([Vector2(416, 330), Vector2(416, 262)])
	await _use("brambles")
	await _walk([Vector2(416, 200)], false)
	_check(_player().position.y > 245, "north brambles block the way")

	# The stones first: the spirit must still make sense without its Voice.
	Input.action_press("cover")
	await _walk([Vector2(416, 370), Vector2(520, 380), Vector2(660, 412), Vector2(686, 380), Vector2(676, 360)])
	Input.action_release("cover")
	await _use("tablet")
	await _walk([Vector2(718, 380), Vector2(712, 268)])
	await _walk([Vector2(700, 200)], false)
	_check(_player().position.y > 255, "alcove brambles block the way")
	await _walk([Vector2(718, 380), Vector2(766, 394)])
	await _use("stone_acorn")
	_check(Story.lit_stones.is_empty(), "wrong first stone lights nothing")
	await _walk([Vector2(790, 430), Vector2(790, 490), Vector2(760, 490)])
	await _use("stone_bud")
	_check(Story.lit_stones.size() == 1, "bud lights")
	await _walk([Vector2(700, 490), Vector2(638, 490)])
	await _use("stone_snow")
	_check(Story.lit_stones.is_empty(), "wrong order resets the stones")
	await _walk([Vector2(700, 490), Vector2(760, 490)])
	await _use("stone_bud")
	await _walk([Vector2(700, 440), Vector2(632, 394)])
	await _use("stone_leaf")
	await _shot("stones")
	await _walk([Vector2(700, 430), Vector2(766, 394)])
	await _use("stone_acorn")
	await _walk([Vector2(700, 430), Vector2(700, 490), Vector2(638, 490)])
	await _use("stone_snow")
	_check(GameManager.has_flag("stones_solved"), "the right order solves the stones")
	await _frames(80)
	await _walk([Vector2(700, 440), Vector2(718, 380), Vector2(708, 280), Vector2(696, 156)])
	await _use("flame_memory", "flame_memory")
	_check(Inventory.has("flame_memory"), "got the flame of Memory")
	await _walk([Vector2(708, 280), Vector2(718, 380), Vector2(660, 412)])
	Input.action_press("cover")
	await _walk([Vector2(520, 380), Vector2(430, 362)])
	Input.action_release("cover")
	await _use("spirit")
	_check(not GameManager.has_flag("brambles_open"), "the spirit still needs its Voice")

	Input.action_press("cover")
	await _walk([Vector2(416, 372), Vector2(330, 360), Vector2(250, 318), Vector2(190, 310), Vector2(110, 336)])
	Input.action_release("cover")
	await _use("flame_voice")
	_check(Inventory.has("flame_voice") and GameManager.spawn == "SafeVoice", "got the flame of Voice, now the safe point")
	await _shot("voice")
	Input.action_press("cover")
	await _walk([Vector2(190, 310), Vector2(250, 318), Vector2(330, 360), Vector2(424, 362)])
	Input.action_release("cover")
	await _use("spirit")
	_check(GameManager.has_flag("brambles_open"), "the spirit opens the north brambles")
	await _frames(80)
	Input.action_press("cover")
	await _walk([Vector2(400, 350), Vector2(410, 260), Vector2(410, 60)])
	Input.action_release("cover")
	await _walk([Vector2(416, 8)], false)
	await _settle()
	_check(_scene() == "Shrine", "the north path leads to the shrine")


func _shrine() -> void:
	Inventory.set_items(["lantern", "journal", "flame_voice", "flame_memory"])
	GameManager.set_flag("opening_seen")
	GameManager.set_flag("gate_open")
	await GameManager.go_to("res://Scenes/Shrine.tscn", "Start")
	await _read_all()
	await _shot("shrine_start")
	_check(Sound.track == "music_shrine" and Sound.is_music_playing(), "shrine music plays")
	await _walk([Vector2(336, 480), Vector2(336, 415)])
	await _shot("shrine_shades")
	await _walk([Vector2(336, 360), Vector2(254, 300)])
	await _use("carving_2")
	await _walk([Vector2(184, 300)])
	await _use("carving_1")
	await _walk([Vector2(336, 330), Vector2(450, 300)])
	await _use("carving_3")
	await _walk([Vector2(336, 306)])
	await _use("seal")
	await _walk([Vector2(336, 200)], false)
	_check(_player().position.y > 285, "the sealed door blocks the way")
	await _walk([Vector2(336, 327)])
	Input.action_press("cover")
	await _frames(100)
	_check(not GameManager.has_flag("seal_open"), "the door needs two full seconds")
	await _shot("seal")
	await _frames(30)
	Input.action_release("cover")
	_check(GameManager.has_flag("seal_open"), "darkness opens the door")
	await _frames(80)
	await _walk([Vector2(336, 240), Vector2(336, 180)])
	await _use("flame_name")
	_check(Inventory.has("flame_name"), "got the flame of the Name")
	await _shot("hollin")

	for ending in [["ending_restored", 2, "restored"], ["ending_freed", 1, "freed"]]:
		await _walk([Vector2(300, 172), Vector2(300, 136), Vector2(336, 136)])
		_check(_player()._nearest() != null and _player()._nearest().event == "altar", "can use the altar")
		await _press("interact")
		await _until_choice()
		await _shot("choice")
		await _press("interact")
		await _settle()
		_check(_scene() == "Shrine" and not GameManager.is_busy(), "'Not yet' changes nothing")
		await _press("interact")
		await _until_choice()
		for i in ending[1]:
			await _press("move_up")
		await _press("interact")
		await _settle()
		_check(_scene() == "Ending" and GameManager.has_flag(ending[0]), "chose %s" % ending[0])
		await _frames(60 * 5)
		await _shot(ending[2])
		_check(Sound.track == "music_" + ending[2], "the ending has its own music")
		var limit := 4000
		while _scene() != "MainMenu" and limit > 0:
			limit -= 1
			if DialogueBox.is_open():
				await _press("interact")
			else:
				await get_tree().physics_frame
		await _settle()
		_check(_scene() == "MainMenu", "%s finishes at the menu" % ending[0])
		GameManager.continue_game()
		await _settle()
		_check(_scene() == "Shrine" and not GameManager.has_flag(ending[0]), "Continue goes back to before the choice")
		_check(GameManager.has_flag("seal_open") and Inventory.items.size() == 5, "nothing is lost")
	await _walk([Vector2(336, 220), Vector2(336, 632)], false)
	await _settle()
	_check(_scene() == "Forest", "the shrine leads back to the forest")


## The phone controls, driven by fake fingers.
func _touch() -> void:
	Inventory.add("lantern")
	await GameManager.go_to("res://Scenes/Village.tscn", "FromEli")
	await _settle()
	_finger(0, Vector2(80, 200), true) # the first touch only wakes the controls
	_finger(0, Vector2(80, 200), false)
	await _frames(3)
	_check(TouchControls.visible, "controls appear after a touch")
	await _shot("touch")
	_finger(0, Vector2(80, 200), true)
	await _frames(2)
	var drag := InputEventScreenDrag.new()
	drag.index = 0
	drag.position = _on_screen(Vector2(120, 200))
	Input.parse_input_event(drag)
	var from := _player().position
	await _frames(40)
	_check(_player().position.x > from.x + 30, "dragging right walks right")
	_finger(1, Vector2(380, 230), true)
	await _frames(5)
	_check(_player().covered, "COVER works while walking")
	_finger(1, Vector2(380, 230), false)
	_finger(0, Vector2(120, 200), false)
	await _frames(5)
	from = _player().position
	await _frames(20)
	_check(not _player().covered and _player().position == from, "letting go stops everything")
	_player().position = Vector2(376, 322)
	await _frames(5)
	_finger(0, Vector2(434, 188), true)
	_finger(0, Vector2(434, 188), false)
	await _frames(5)
	_check(DialogueBox.is_open(), "USE looks at things")
	for i in 8:
		_finger(0, Vector2(240, 100), true)
		_finger(0, Vector2(240, 100), false)
		await _frames(5)
	_check(not GameManager.is_busy(), "tapping moves through text")


func _finger(index: int, at: Vector2, down: bool) -> void:
	var event := InputEventScreenTouch.new()
	event.index = index
	event.position = _on_screen(at)
	event.pressed = down
	Input.parse_input_event(event)


func _on_screen(at: Vector2) -> Vector2:
	return get_tree().root.get_final_transform() * at


func _until_choice() -> void:
	var limit := 2000
	while not DialogueBox.is_choosing() and limit > 0:
		limit -= 1
		if DialogueBox.is_open():
			await _press("interact")
		else:
			await get_tree().physics_frame
	_check(limit > 0, "the choice appears", true)


# --- Helpers ---

func _check(ok: bool, what: String, quiet := false) -> void:
	if not ok:
		failures += 1
	if not ok or not quiet:
		print("%s  %s" % ["ok  " if ok else "FAIL", what])


func _scene() -> String:
	var scene := get_tree().current_scene
	return scene.name if scene else &""


func _player() -> CharacterBody2D:
	return get_tree().current_scene.get_node("Player")


func _frames(count: int) -> void:
	for i in count:
		await get_tree().physics_frame


func _press(action: String) -> void:
	for down in [true, false]:
		var event := InputEventAction.new()
		event.action = action
		event.pressed = down
		Input.parse_input_event(event)
		await _frames(2)


func _settle() -> void:
	await _frames(3)
	while GameManager.changing_scene:
		await get_tree().physics_frame
	await _frames(3)


## Press E until the current event is finished.
func _read_all() -> void:
	await _frames(3)
	var limit := 2000
	while GameManager.is_busy() and limit > 0:
		limit -= 1
		if DialogueBox.is_open():
			await _press("interact")
		else:
			await get_tree().physics_frame
	_check(limit > 0, "event finished", true)
	await _frames(3)


func _use(event: String, picture := "") -> void:
	await _frames(3)
	var target: Interactable = _player()._nearest()
	_check(target != null and target.event == event, "can use '%s' (found '%s')" % [event, target.event if target else "nothing"])
	await _press("interact")
	if picture:
		await _frames(110)
		if not DialogueBox._arrow.visible:
			await _frames(60)
		await _press("interact")
		await _frames(240)
		await _shot(picture)
	await _read_all()


func _leave(to: String) -> void:
	await _walk([Vector2(240, 190), Vector2(240, 207)], false)
	await _settle()
	_check(_scene() == to, "leaving leads to %s" % to)


func _walk(points: Array, must_arrive := true) -> void:
	for point: Vector2 in points:
		var limit := 600
		var stuck := 0
		while limit > 0 and stuck < 20 and not GameManager.is_busy():
			var offset := point - _player().position
			if offset.length() < 2.5:
				break
			var last := _player().position
			_steer(offset.normalized())
			await get_tree().physics_frame
			stuck = stuck + 1 if _player().position.distance_to(last) < 0.1 else 0
			limit -= 1
		_steer(Vector2.ZERO)
		if GameManager.is_busy():
			return
		if must_arrive and _player().position.distance_to(point) > 12:
			_check(false, "walk to %s in %s stopped at %s" % [point, _scene(), _player().position.round()])


func _steer(direction: Vector2) -> void:
	for pair in [["move_right", direction.x], ["move_left", -direction.x], ["move_down", direction.y], ["move_up", -direction.y]]:
		if pair[1] > 0.05:
			Input.action_press(pair[0], pair[1])
		else:
			Input.action_release(pair[0])


func _speed() -> float:
	await _frames(5)
	var from := _player().position
	Input.action_press("move_left")
	await _frames(1)
	from = _player().position
	await _frames(30)
	var moved := _player().position.distance_to(from)
	Input.action_release("move_left")
	return moved / 0.5


func _shot(shot_name: String) -> void:
	if not shots:
		return
	await _frames(25)
	await RenderingServer.frame_post_draw
	DirAccess.make_dir_recursive_absolute("res://tests/shots")
	get_viewport().get_texture().get_image().save_png("res://tests/shots/%s.png" % shot_name)
