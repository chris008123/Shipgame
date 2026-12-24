class_name Interactable
extends Area2D
## Something Eli can use with E, or walk into if `walk_in` is on.

## Name of the event in story.gd.
@export var event := ""
## Fires when Eli steps on it instead of waiting for E.
@export var walk_in := false
## Once this flag is set the object disappears (for things that are taken).
@export var gone_when_flag := ""
## It only exists after this flag is set.
@export var needs_flag := ""
@export var prompt_height := 20.0


func _ready() -> void:
	GameManager.flag_changed.connect(func(_flag: String) -> void: _refresh())
	_refresh()
	if walk_in:
		body_entered.connect(_on_body_entered)


func is_available() -> bool:
	if not needs_flag.is_empty() and not GameManager.has_flag(needs_flag):
		return false
	return gone_when_flag.is_empty() or not GameManager.has_flag(gone_when_flag)


func prompt_position() -> Vector2:
	return global_position - Vector2(0, prompt_height)


func _refresh() -> void:
	visible = is_available()


func _on_body_entered(_body: Node2D) -> void:
	if is_available() and not GameManager.is_busy():
		Story.play(event)
