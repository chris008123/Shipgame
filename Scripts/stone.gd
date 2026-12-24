extends StaticBody2D
## One of the four season stones. Glows while it is lit.

@export_enum("bud", "leaf", "acorn", "snow") var season := "bud"


func _ready() -> void:
	Story.stones_changed.connect(_refresh)
	_refresh()


func _refresh() -> void:
	var lit := GameManager.has_flag("stones_solved") or season in Story.lit_stones
	$Sprite.texture = load("res://Assets/Sprites/Props/stone_%s%s.png" % [season, "_lit" if lit else ""])
	$Light.enabled = lit
