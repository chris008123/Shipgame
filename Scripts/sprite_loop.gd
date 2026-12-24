extends Sprite2D
## Plays every frame of its sheet in a loop.

@export var frames_per_second := 6.0

var _time := randf() * 4.0


func _process(delta: float) -> void:
	_time += delta * frames_per_second
	frame = int(_time) % (hframes * vframes)
