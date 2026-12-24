extends StaticBody2D
## Blocks the way until a story flag is set, then fades out.

@export var opens_with_flag := ""


func _ready() -> void:
	if GameManager.has_flag(opens_with_flag):
		queue_free()
	else:
		GameManager.flag_changed.connect(_on_flag_changed)


func _on_flag_changed(flag: String) -> void:
	if flag != opens_with_flag:
		return
	Sound.play("seal" if flag == "seal_open" else "brambles")
	var tween := create_tween()
	tween.tween_property(self, "modulate:a", 0.0, 1.0)
	tween.tween_callback(queue_free)
