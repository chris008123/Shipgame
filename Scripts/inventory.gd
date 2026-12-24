extends CanvasLayer
## Keys and the lantern are shown top-left, flames top-right.

const NAMES := {
	"lantern": "the lantern",
	"elder_key": "the elder's key",
	"workshop_key": "the workshop key",
	"journal": "Gran's journal",
	"gate_key": "the gate key",
	"flame_voice": "the flame of Voice",
	"flame_memory": "the flame of Memory",
	"flame_name": "the flame of the Name",
}

var items: Array[String] = []

@onready var _icons: HBoxContainer = $Icons
@onready var _flames: HBoxContainer = $Flames


func has(item: String) -> bool:
	return item in items


func add(item: String) -> void:
	if not has(item):
		items.append(item)
		_refresh()


func clear() -> void:
	set_items([])


func set_items(new_items: Array) -> void:
	items.assign(new_items)
	_refresh()


func _refresh() -> void:
	for icon in _icons.get_children() + _flames.get_children():
		icon.free()
	for item in items:
		var icon := TextureRect.new()
		icon.texture = load("res://Assets/Sprites/Items/%s.png" % item)
		icon.stretch_mode = TextureRect.STRETCH_KEEP_CENTERED
		icon.tooltip_text = NAMES.get(item, item)
		if item.begins_with("flame_"):
			var first_frame := AtlasTexture.new()
			first_frame.atlas = icon.texture
			first_frame.region = Rect2(0, 0, 32, 40)
			icon.texture = first_frame
			icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
			icon.stretch_mode = TextureRect.STRETCH_SCALE
			icon.custom_minimum_size = Vector2(16, 20)
			_flames.add_child(icon)
		else:
			_icons.add_child(icon)
