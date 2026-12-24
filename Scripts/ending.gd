extends Node2D
## Both endings: the village square, dressed by the choice at the altar.

const DAWN := Color("ffe9cf")


func _ready() -> void:
	Inventory.hide()
	tree_exiting.connect(Inventory.show)
	var freed := GameManager.has_flag("ending_freed")
	$Freed.visible = freed
	$Restored.visible = not freed
	var picture := "lantern_free" if freed else "lantern_lit"
	$Props/LanternDark/Sprite.texture = load("res://Assets/Sprites/Props/%s.png" % picture)
	for person in $Villagers.get_children():
		person.get_node("Person").modulate.a = 0.0
	_play(freed)


func _play(freed: bool) -> void:
	while GameManager.is_busy():
		await get_tree().process_frame
	var tween := create_tween().set_parallel()
	if freed:
		tween.tween_property($NightTint, "color", DAWN, 4.0)
	for person in $Villagers.get_children():
		tween.tween_property(person.get_node("Shade"), "modulate:a", 0.0, 2.0)
		tween.tween_property(person.get_node("Person"), "modulate:a", 1.0, 2.0)
	await tween.finished
	await get_tree().create_timer(1.5).timeout
	Story.play("ending_freed" if freed else "ending_restored")
