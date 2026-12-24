extends StaticBody2D
## The forest gate. Opens when the gate_open flag is set.

const OPEN := preload("res://Assets/Sprites/Props/gate_open.png")


func _ready() -> void:
	GameManager.flag_changed.connect(_on_flag_changed)
	_refresh()


func _refresh() -> void:
	if GameManager.has_flag("gate_open"):
		$Sprite.texture = OPEN
		$Doors.set_deferred("disabled", true)


func _on_flag_changed(flag: String) -> void:
	if flag == "gate_open":
		Sound.play("door")
		_refresh()
