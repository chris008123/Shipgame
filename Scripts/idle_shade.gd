extends Node2D
## A Shade that stands still and breathes. In the shrine they watch Eli pass.

@export var watches := false

@onready var _eyes_home: Vector2 = $Eyes.position


func _process(_delta: float) -> void:
	$Eyes.frame = $Body.frame
	if not watches:
		return
	if Inventory.has("flame_name"):
		$Eyes.position = _eyes_home + Vector2(0, 2) # head bowed
		return
	var player := get_tree().get_first_node_in_group("player") as Node2D
	if player:
		var side := clampf((player.global_position.x - global_position.x) / 24.0, -2.0, 2.0)
		$Eyes.position = _eyes_home + Vector2(roundf(side), 0)
