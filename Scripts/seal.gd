extends Area2D
## The marked floor before the shrine door. Standing here with the lantern
## covered makes the symbol glow, and after two seconds the door opens.

const SECONDS := 2.0

var _held := 0.0


func _physics_process(delta: float) -> void:
	if GameManager.has_flag("seal_open"):
		$Glyph.modulate.a = 1.0
		return
	var hiding := false
	for body in get_overlapping_bodies():
		hiding = hiding or body.covered
	_held = clampf(_held + (delta if hiding else -delta * 2.0), 0.0, SECONDS)
	$Glyph.modulate.a = _held / SECONDS
	if _held >= SECONDS:
		GameManager.set_flag("seal_open")
		GameManager.save_game()
