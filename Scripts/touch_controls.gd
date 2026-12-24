extends CanvasLayer
## On-screen controls for phones. They appear at the first touch.
## Left half: drag to walk. Right side: USE, and hold COVER.
## While text is open, tap anywhere to continue.

const STICK_RADIUS := 26.0
const BUTTON_RADIUS := 24.0

var active := false
var _stick_finger := -1
var _cover_finger := -1
var _stick_origin := Vector2.ZERO

@onready var _stick: Node2D = $Stick
@onready var _knob: Node2D = $Stick/Knob
@onready var _use: Node2D = $Use
@onready var _cover: Node2D = $Cover


func _ready() -> void:
	active = OS.has_feature("mobile")
	_stick_origin = _stick.position


func _process(_delta: float) -> void:
	var playing := get_tree().get_first_node_in_group("player") != null
	visible = active and playing and not GameManager.is_busy()
	_cover.visible = Inventory.has("lantern")
	if not visible and (_stick_finger != -1 or _cover_finger != -1):
		_release_stick()
		_release_cover()


func _input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		active = true
		if event.pressed:
			_touch(event)
		elif event.index == _stick_finger:
			_release_stick()
		elif event.index == _cover_finger:
			_release_cover()
	elif event is InputEventScreenDrag and event.index == _stick_finger:
		_move_stick(event.position)


func _touch(event: InputEventScreenTouch) -> void:
	if DialogueBox.is_open():
		if not DialogueBox.is_choosing():
			_press_interact()
	elif not visible:
		return
	elif event.position.distance_to(_use.position) < BUTTON_RADIUS * 1.3:
		_press_interact()
	elif _cover.visible and event.position.distance_to(_cover.position) < BUTTON_RADIUS * 1.3:
		_cover_finger = event.index
		_cover.modulate = Color(1.6, 1.4, 1.0)
		Input.action_press("cover")
	elif event.position.x < 240 and _stick_finger == -1:
		_stick_finger = event.index
		_stick.position = event.position
		_move_stick(event.position)


func _press_interact() -> void:
	for down in [true, false]:
		var press := InputEventAction.new()
		press.action = "interact"
		press.pressed = down
		Input.parse_input_event(press)


func _move_stick(point: Vector2) -> void:
	var pull := ((point - _stick.position) / STICK_RADIUS).limit_length(1.0)
	_knob.position = pull * STICK_RADIUS
	_steer(pull if pull.length() > 0.25 else Vector2.ZERO)


func _steer(pull: Vector2) -> void:
	var pulls := {"move_right": pull.x, "move_left": -pull.x, "move_down": pull.y, "move_up": -pull.y}
	for action: String in pulls:
		if pulls[action] > 0.0:
			Input.action_press(action, pulls[action])
		else:
			Input.action_release(action)


func _release_stick() -> void:
	_stick_finger = -1
	_stick.position = _stick_origin
	_knob.position = Vector2.ZERO
	_steer(Vector2.ZERO)


func _release_cover() -> void:
	_cover_finger = -1
	_cover.modulate = Color.WHITE
	Input.action_release("cover")
