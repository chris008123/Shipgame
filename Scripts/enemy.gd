extends Node2D
## A Shade that moves. It drifts between two points, and follows the lantern
## when it can see it. Covering the lantern makes it lose interest.

const PATROL_SPEED := 24.0
const CHASE_SPEED := 52.0
const SIGHT := 72.0
const GIVE_UP := 140.0
const TOUCH := 12.0

## It walks from `home - patrol` to `home + patrol`.
@export var patrol := Vector2(0, 32)

var chasing := false
var _home: Vector2
var _side := 1.0
var _rest := 0.0

@onready var _body: Sprite2D = $Body
@onready var _eyes: Sprite2D = $Eyes


func _ready() -> void:
	_home = position


func _physics_process(delta: float) -> void:
	_eyes.frame = _body.frame
	if GameManager.is_busy():
		return
	var player := get_tree().get_first_node_in_group("player") as Node2D
	if player == null:
		return
	_rest = maxf(_rest - delta, 0.0)
	var sees_light: bool = Inventory.has("lantern") and not player.covered
	var distance := position.distance_to(player.position)
	if chasing and (not sees_light or position.distance_to(_home) > GIVE_UP):
		chasing = false
		_rest = 1.0
	elif not chasing and _rest == 0.0 and sees_light and distance < SIGHT:
		chasing = true
		Sound.play("breath", -2.0, 0.1)

	var goal := player.position if chasing else _home + patrol * _side
	position = position.move_toward(goal, (CHASE_SPEED if chasing else PATROL_SPEED) * delta)
	if not chasing and position.distance_to(goal) < 1.0:
		_side = -_side
	if sees_light and distance < TOUCH:
		Story.play("caught")
