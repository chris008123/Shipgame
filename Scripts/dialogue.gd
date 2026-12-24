extends CanvasLayer
## The text box. Use: await DialogueBox.say("Eli", "Gran?")
## An empty speaker means narration, which is shown slanted.

signal advanced
signal chosen(index: int)

const LETTERS_PER_SECOND := 45.0
const NARRATION := Color("b9c4e6")
const SPEECH := Color("f4eee0")
const PORTRAITS := {
	"Eli": "res://Assets/Sprites/Characters/eli.png",
	"Gran": "res://Assets/Sprites/Characters/grandmother.png",
	"???": "res://Assets/Sprites/Characters/spirit.png",
	"Hollin": "res://Assets/Sprites/Characters/spirit.png",
}

var _slanted := FontVariation.new()

var _choice := 0

@onready var _choices: VBoxContainer = $Choices
@onready var _panel: Control = $Panel
@onready var _portrait: TextureRect = $Panel/Portrait
@onready var _speaker: Label = $Panel/Speaker
@onready var _text: Label = $Panel/Text
@onready var _arrow: Label = $Panel/Arrow


func _ready() -> void:
	_slanted.base_font = ThemeDB.fallback_font
	_slanted.variation_transform = Transform2D(Vector2(1, 0.2), Vector2(0, 1), Vector2.ZERO)
	_panel.hide()
	_choices.hide()


func is_open() -> bool:
	return _panel.visible or _choices.visible


func is_choosing() -> bool:
	return _choices.visible


## Show a list and wait for a pick. Returns its position, starting at 0.
func choose(options: Array) -> int:
	for old in _choices.get_children():
		old.free()
	for i in options.size():
		var button := Button.new()
		button.text = options[i]
		button.focus_mode = Control.FOCUS_NONE
		button.add_theme_font_size_override("font_size", 13)
		button.add_theme_stylebox_override("normal", _panel.get_theme_stylebox("panel"))
		button.add_theme_stylebox_override("hover", _panel.get_theme_stylebox("panel"))
		button.pressed.connect(func() -> void: chosen.emit(i))
		_choices.add_child(button)
	_highlight(options.size() - 1) # start on the safe answer
	_choices.show()
	var index: int = await chosen
	_choices.hide()
	return index


func _highlight(index: int) -> void:
	_choice = posmod(index, _choices.get_child_count())
	for i in _choices.get_child_count():
		_choices.get_child(i).modulate = Color("ffe08c") if i == _choice else Color(0.65, 0.65, 0.75)


func say(speaker: String, text: String) -> void:
	var narration := speaker.is_empty()
	_speaker.text = speaker
	_speaker.visible = not narration
	_portrait.visible = PORTRAITS.has(speaker)
	if _portrait.visible:
		var face := AtlasTexture.new()
		face.atlas = load(PORTRAITS[speaker])
		face.region = Rect2(8, 2, 16, 16)
		_portrait.texture = face
	var left := 72.0 if _portrait.visible else 14.0
	_speaker.position.x = left
	_text.position = Vector2(left, 10 if narration else 24)
	_text.size = Vector2(_panel.size.x - left - 18, 0)
	_text.add_theme_color_override("font_color", NARRATION if narration else SPEECH)
	if narration:
		_text.add_theme_font_override("font", _slanted)
	else:
		_text.remove_theme_font_override("font")
	_text.text = text
	_text.visible_ratio = 0.0
	_arrow.hide()
	_panel.show()
	await advanced
	_panel.hide()


func _process(delta: float) -> void:
	if not _panel.visible or _arrow.visible:
		return
	var letters_before := _text.visible_characters
	_text.visible_ratio += delta * LETTERS_PER_SECOND / maxf(_text.text.length(), 1.0)
	if letters_before / 3 != _text.visible_characters / 3:
		Sound.play("blip", -8.0, 0.06)
	if _text.visible_ratio >= 1.0:
		_arrow.show()


## First press finishes the line, second press moves on.
func _input(event: InputEvent) -> void:
	if is_choosing():
		if event.is_action_pressed("move_up"):
			_highlight(_choice - 1)
		elif event.is_action_pressed("move_down"):
			_highlight(_choice + 1)
		elif event.is_action_pressed("interact"):
			chosen.emit(_choice)
		else:
			return
		get_viewport().set_input_as_handled()
		return
	if not is_open() or not event.is_action_pressed("interact"):
		return
	get_viewport().set_input_as_handled()
	if _arrow.visible:
		advanced.emit()
	else:
		_text.visible_ratio = 1.0
		_arrow.show()
