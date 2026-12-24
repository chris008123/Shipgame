extends CharacterBody2D
## Eli: walking, covering the lantern, and using things.

const SPEED := 70.0
const COVERED_SPEED := 40.0
const WALK_FPS := 7.0
const LIGHT_OPEN := 1.1
const LIGHT_COVERED := 0.25
const WITH_LANTERN := preload("res://Assets/Sprites/Characters/eli.png")
const WITHOUT_LANTERN := preload("res://Assets/Sprites/Characters/eli_no_lantern.png")

## Shades will read this: a covered lantern cannot be seen.
var covered := false
var _row := 0
var _walk_time := 0.0

@onready var _sprite: Sprite2D = $Sprite
@onready var _light: PointLight2D = $LanternLight
@onready var _reach: Area2D = $Reach
@onready var _prompt: Label = $Prompt
@onready var camera: Camera2D = $Camera


func _ready() -> void:
	add_to_group("player")
	_prompt.reset_size() # shrink the box to fit its small text


func _physics_process(delta: float) -> void:
	var busy := GameManager.is_busy()
	var has_lantern := Inventory.has("lantern")
	var was_covered := covered
	covered = has_lantern and not busy and Input.is_action_pressed("cover")
	if covered != was_covered:
		Sound.play("cover" if covered else "uncover")
	var direction := Vector2.ZERO
	if not busy:
		direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction * (COVERED_SPEED if covered else SPEED)
	move_and_slide()
	_animate(direction, delta)

	_sprite.texture = WITH_LANTERN if has_lantern and not covered else WITHOUT_LANTERN
	var brightness := 0.0
	if has_lantern:
		brightness = LIGHT_COVERED if covered else LIGHT_OPEN
	_light.energy = move_toward(_light.energy, brightness, delta * 5.0)

	var target := _nearest()
	_prompt.visible = target != null and not busy
	if target:
		_prompt.text = "USE" if TouchControls.active else "E"
		_prompt.global_position = target.prompt_position() - Vector2(_prompt.size.x / 2, _prompt.size.y)


func _animate(direction: Vector2, delta: float) -> void:
	if direction == Vector2.ZERO:
		_walk_time = 0.0
		_sprite.frame = _row * 4
		return
	if absf(direction.x) > absf(direction.y):
		_row = 2
		_sprite.flip_h = direction.x < 0
	else:
		_row = 1 if direction.y < 0 else 0
		_sprite.flip_h = false
	var step_before := int(_walk_time)
	_walk_time += delta * WALK_FPS * velocity.length() / SPEED
	_sprite.frame = _row * 4 + int(_walk_time) % 4
	if int(_walk_time) != step_before and int(_walk_time) % 2 == 1:
		var stone := GameManager.scene_path == Story.SHRINE
		Sound.play("step_stone" if stone else "step_dirt", -6.0, 0.12)


func _nearest() -> Interactable:
	var best: Interactable = null
	for area in _reach.get_overlapping_areas():
		if area is Interactable and not area.walk_in and area.is_available():
			if best == null or global_position.distance_squared_to(area.global_position) \
					< global_position.distance_squared_to(best.global_position):
				best = area
	return best


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("interact") and not GameManager.is_busy():
		var target := _nearest()
		if target:
			Story.play(target.event)
