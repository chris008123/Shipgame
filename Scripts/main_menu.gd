extends Control


func _ready() -> void:
	Inventory.clear()
	Sound.play_scene(GameManager.MENU)
	$Buttons/Continue.visible = GameManager.has_save()
	$Buttons/NewGame.pressed.connect(func() -> void: _start(GameManager.new_game))
	$Buttons/Continue.pressed.connect(func() -> void: _start(GameManager.continue_game))
	$Buttons/Quit.pressed.connect(get_tree().quit)
	($Buttons/Continue if $Buttons/Continue.visible else $Buttons/NewGame).grab_focus()


func _start(action: Callable) -> void:
	for button: Button in $Buttons.get_children():
		button.disabled = true
	action.call()
