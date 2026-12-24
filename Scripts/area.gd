extends Node2D
## Root of every walkable scene. Puts Eli at the right Marker2D.

## The part of the world the camera may show, in pixels.
@export var camera_rect := Rect2i(0, 0, 480, 270)

## Story event for the first visit, and the flag that remembers it.
@export var enter_event := ""
@export var enter_flag := ""


func _ready() -> void:
	var player: CharacterBody2D = $Player
	var marker := get_node_or_null(NodePath(GameManager.spawn)) as Marker2D
	if marker == null:
		marker = $Start
	player.position = marker.position
	player.camera.limit_left = camera_rect.position.x
	player.camera.limit_top = camera_rect.position.y
	player.camera.limit_right = camera_rect.end.x
	player.camera.limit_bottom = camera_rect.end.y
	player.camera.reset_smoothing()
	if enter_event and not GameManager.has_flag(enter_flag):
		while GameManager.is_busy():
			await get_tree().process_frame
		GameManager.set_flag(enter_flag)
		Story.play(enter_event)
