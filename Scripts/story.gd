extends Node
## Every piece of story text and what it does. An Interactable's `event`
## is the name of a function here with an underscore in front.

signal stones_changed

const VILLAGE := "res://Scenes/Village.tscn"
const FOREST := "res://Scenes/Forest.tscn"
const SHRINE := "res://Scenes/Shrine.tscn"
const SEASONS: Array[String] = ["bud", "leaf", "acorn", "snow"]

var running := false
## Season stones touched so far, in order.
var lit_stones: Array[String] = []


func play(event: String) -> void:
	if running:
		return
	var method := "_" + event
	if not has_method(method):
		push_error("No story event called '%s'" % event)
		return
	running = true
	await call(method)
	running = false


func _say(speaker: String, text: String) -> void:
	await DialogueBox.say(speaker, text)


func _narrate(text: String) -> void:
	await DialogueBox.say("", text)


func _collect(item: String) -> void:
	Inventory.add(item)
	Sound.play("chime")
	GameManager.set_flag("got_" + item)
	GameManager.save_game()


# --- Eli's house ---

func _opening() -> void:
	GameManager.set_black(true)
	await _narrate("Every night of Eli's life, the lantern in the square has burned.")
	await _narrate("Tonight he wakes because it is dark.")
	await GameManager.fade(false, 1.2)
	await _say("Eli", "Gran?")
	GameManager.set_flag("opening_seen")
	GameManager.save_game()


func _note() -> void:
	Sound.play("paper")
	await _narrate("Gran's handwriting. The ink is still wet.")
	await _narrate("\"If the light ever goes out, find the three lost flames. But remember, not everything hiding in the darkness is your enemy.\"")
	await _say("Eli", "Gran, what did you do?")


func _lantern() -> void:
	await _narrate("Gran's old lantern, burning beside the bed. It has been there every night since he was small.")
	await _say("Eli", "This one still works.")
	_collect("lantern")
	await _narrate("You got the lantern. Hold %s to cover its light." % ("COVER" if TouchControls.active else "Shift"))


func _exit_eli() -> void:
	if not Inventory.has("lantern"):
		await _narrate("It's black out there. Eli needs a light.")
		return
	Sound.play("door")
	await GameManager.go_to(VILLAGE, "FromEli")


# --- The village ---

func _great_lantern() -> void:
	await _narrate("The glass is cracked from the inside.")
	await _say("Eli", "It's never been out. Not once.")


func _shade_bakery() -> void:
	await _narrate("It doesn't turn around. Its hands fold, press, and fold again.")
	await _say("Eli", "Hello?")


func _shade_pond() -> void:
	await _narrate("A small one. It is looking at a wooden boat in the reeds.")


func _shade_gate() -> void:
	await _narrate("It stands very straight, one hand out, as if counting people through.")


func _sign() -> void:
	await _narrate("NORTH: THE WHISPERING FOREST. Gate locked at dusk. See the lantern workshop for the key.")


func _door_eli() -> void:
	Sound.play("door")
	await GameManager.go_to("res://Scenes/EliHouse.tscn", "Door")


func _door_bakery() -> void:
	Sound.play("door")
	await GameManager.go_to("res://Scenes/Bakery.tscn", "Door")


func _door_elder() -> void:
	if not Inventory.has("elder_key"):
		await _narrate("Locked. A card in the window says: \"Spare key with the baker.\"")
		return
	Sound.play("door")
	await GameManager.go_to("res://Scenes/ElderHouse.tscn", "Door")


func _door_workshop() -> void:
	if not Inventory.has("workshop_key"):
		await _narrate("Gran's workshop. She never lets anyone in. The elder keeps a spare key.")
		return
	Sound.play("door")
	await GameManager.go_to("res://Scenes/Workshop.tscn", "Door")


func _gate() -> void:
	if not Inventory.has("gate_key"):
		await _narrate("The gate is locked. Gran keeps this key in her workshop.")
		return
	GameManager.set_flag("gate_open")
	GameManager.save_game()


func _to_forest() -> void:
	await GameManager.go_to(FOREST, "Start")


# --- Bakery ---

func _bread() -> void:
	await _narrate("The bread is still warm. Someone has pressed a thumb into the last loaf and stopped.")


func _flour() -> void:
	if GameManager.has_flag("got_elder_key"):
		await _narrate("Only flour.")
		return
	await _narrate("Something hard is under the sack.")
	_collect("elder_key")
	await _narrate("You got the elder's key.")


func _exit_bakery() -> void:
	Sound.play("door")
	await GameManager.go_to(VILLAGE, "FromBakery")


# --- Elder's house ---

func _ledger() -> void:
	Sound.play("paper")
	await _narrate("\"Year 1. The lantern is lit. No wolves. No fever. No one lost.\"")
	await _narrate("\"Year 2. The same. We have agreed not to speak of how.\"")
	await _narrate("\"Year 31. The children think it has always been here. Good.\"")
	await _say("Eli", "Speak of how what?")


func _key_hook() -> void:
	if GameManager.has_flag("got_workshop_key"):
		await _narrate("An empty hook.")
		return
	await _narrate("A copper key with a paper tag: \"Keeper's workshop. Do not lend.\"")
	_collect("workshop_key")
	await _narrate("You got the workshop key.")


func _exit_elder() -> void:
	Sound.play("door")
	await GameManager.go_to(VILLAGE, "FromElder")


# --- Workshop ---

func _bench() -> void:
	await _narrate("Rags, oil and a tin of polish. The oil has never been opened.")
	await _say("Eli", "Then what was it burning?")


func _floorboard() -> void:
	Sound.play("paper")
	if not GameManager.has_flag("journal_read"):
		await _narrate("One board is newer than the rest. There is a journal under it.")
	await _narrate("\"Thirty years I have cleaned that glass. I tell them it hums. It does not hum.\"")
	await _narrate("\"Tonight it asked me what day it was. It asks every night. I have never once answered.\"")
	await _narrate("\"I will leave Eli the plain lantern. An honest flame should keep him himself.\"")
	await _narrate("\"If I am wrong, may he forgive me. If I am right, may it.\"")
	if GameManager.has_flag("journal_read"):
		return
	GameManager.set_flag("journal_read")
	_collect("journal")
	_collect("gate_key")
	await _narrate("You got Gran's journal. The gate key is tucked inside the cover.")


func _exit_workshop() -> void:
	Sound.play("door")
	await GameManager.go_to(VILLAGE, "FromWorkshop")


# --- The forest ---

func _forest_enter() -> void:
	await _narrate("The trees are leaning toward the village. Or away from something in it.")


func _forest_to_village() -> void:
	await GameManager.go_to(VILLAGE, "FromForest")


func _shade_seen() -> void:
	GameManager.set_flag("shade_seen")
	await _say("Eli", "It's looking at the lantern. Not at me.")


func _caught() -> void:
	await _narrate("Cold hands close around the lantern. Gently.")
	await GameManager.fade(true, 0.8)
	await _narrate("When Eli opens his eyes, he is back where he was safe.")
	await GameManager.go_to(GameManager.scene_path, GameManager.spawn)


func _spirit() -> void:
	if GameManager.has_flag("brambles_open"):
		await _say("???", "Go to the shrine. I would rather you saw it than believed me.")
	elif not Inventory.has("flame_voice"):
		await _say("???", "...")
		var spirit := get_tree().current_scene.get_node("Spirit") as Node2D
		var home := spirit.position
		var tween := create_tween()
		tween.tween_property(spirit, "position", home - Vector2(36, 0), 1.0)
		await tween.finished
		await _narrate("It drifts west, stops, and looks back at Eli.")
		await _say("Eli", "You want me to go that way?")
		tween = create_tween()
		tween.tween_property(spirit, "position", home, 0.8)
		await tween.finished
	elif not Inventory.has("flame_memory"):
		if not GameManager.has_flag("spirit_thanked"):
			await _say("???", "You carried that carefully. Thank you.")
		await _say("???", "There is another. East, where the stones keep the year.")
		if not GameManager.has_flag("spirit_thanked"):
			await _say("Eli", "What are you?")
			await _say("???", "I had a word for it. It was taken with the rest.")
			GameManager.set_flag("spirit_thanked")
	else:
		await _say("???", "I remember hands. A ring of iron. Glass.")
		await _say("Eli", "Did something trap you?")
		await _say("???", "Go to the shrine. I would rather you saw it than believed me.")
		GameManager.set_flag("brambles_open")
		GameManager.save_game()
		await _narrate("The brambles to the north draw back like a curtain.")


func _flame_voice() -> void:
	await _narrate("A blue flame, burning on nothing. It sounds like someone about to speak.")
	_collect("flame_voice")
	GameManager.set_safe_point("SafeVoice")
	await _narrate("You got the flame of Voice.")


func _flame_memory() -> void:
	await _narrate("An orange flame. For a moment Eli remembers something that never happened to him.")
	await _narrate("Snow. A circle of people. A small glass door, and warmth, and then the door shutting.")
	_collect("flame_memory")
	GameManager.set_safe_point("SafeMemory")
	await _narrate("You got the flame of Memory.")


func _brambles() -> void:
	await _narrate("Thorns, woven tight across the path.")


func _tablet() -> void:
	await _narrate("\"First it wakes. Then it grows. Then it gives. Then it sleeps.\"")


func _stone_bud() -> void:
	await _touch_stone("bud")


func _stone_leaf() -> void:
	await _touch_stone("leaf")


func _stone_acorn() -> void:
	await _touch_stone("acorn")


func _stone_snow() -> void:
	await _touch_stone("snow")


func _touch_stone(season: String) -> void:
	if GameManager.has_flag("stones_solved") or season in lit_stones:
		return
	if season != SEASONS[lit_stones.size()]:
		lit_stones.clear()
		stones_changed.emit()
		await _narrate("The hum stops. The stones go dark.")
		return
	lit_stones.append(season)
	Sound.play("stone_hum")
	stones_changed.emit()
	if lit_stones.size() == SEASONS.size():
		GameManager.set_flag("stones_solved")
		GameManager.save_game()
		await _narrate("The stones hum. The brambles let go.")


func _to_shrine() -> void:
	await GameManager.go_to(SHRINE, "Start")


# --- The shrine ---

func _shrine_enter() -> void:
	await _narrate("They are all here. None of them move.")
	await _say("Eli", "You're not chasing me. You're waiting.")


func _shrine_to_forest() -> void:
	await GameManager.go_to(FOREST, "FromShrine")


func _carving_1() -> void:
	await _narrate("People with no faces, in snow. At the edge of the trees, something green is watching them.")
	await _narrate("\"In the hard winter it came to us, because it heard us weeping.\"")


func _carving_2() -> void:
	await _narrate("The people hold hands around a lantern. The green thing is inside.")
	await _narrate("\"We asked it in to get warm.\"")
	await _say("Eli", "Oh.")


func _carving_3() -> void:
	await _narrate("The lantern hangs over the village. Every person beneath it has a long black shadow.")
	await _narrate("\"What lives by the light will be shadow without it.\" A name below has been scratched away.")
	await _say("Eli", "The shadows. They're everyone.")


func _seal() -> void:
	await _narrate("\"What the light hides, the dark will show.\"")


func _flame_name() -> void:
	await _narrate("A green flame, very small and very steady. The Shades bow their heads.")
	_collect("flame_name")
	GameManager.set_safe_point("SafeName")
	await _narrate("You got the flame of the Name.")
	await _say("Hollin", "Hollin. That was it. My name is Hollin.")
	await _say("Hollin", "The darkness did not take your village, Eli. It is only what was left when I was gone.")
	await _say("Eli", "Did you hurt them?")
	await _say("Hollin", "No. But I did not stay, either. I have thought about whether that is the same.")
	var player := get_tree().get_first_node_in_group("player") as Node2D
	var tween := create_tween()
	tween.tween_property(get_tree().current_scene.get_node("Maren"), "position", player.position - Vector2(20, 0), 1.6)
	await tween.finished
	await _narrate("Maren's Shade reaches out and rests its hand on Eli's lantern.")
	await _say("Eli", "Gran. You're cold.")


func _altar() -> void:
	await _narrate("Three flames. One lantern. It would only take a moment.")
	if not GameManager.has_flag("altar_heard"):
		await _say("Hollin", "If I go back in, they wake as they were. Warm. Safe.")
		await _say("Hollin", "They will not remember.")
		await _say("Hollin", "If I go home, they wake too. But winter will be winter again.")
		await _say("Hollin", "I cannot promise you wolves will be kind.")
		await _say("Eli", "What do you want?")
		await _say("Hollin", "You are the first to ask.")
		await _say("Hollin", "I will not stop you. I have been a wall. I won't be one now.")
		GameManager.set_flag("altar_heard")
		GameManager.save_game()
	var answer: int = await DialogueBox.choose(["Restore the lantern", "Free Hollin", "Not yet"])
	if answer == 2:
		return
	GameManager.set_flag("ending_restored" if answer == 0 else "ending_freed")
	await GameManager.go_to(GameManager.ENDING)


# --- The endings ---

func _ending_restored() -> void:
	await _narrate("Hollin steps into the glass without being asked twice.")
	await _narrate("The light comes back all at once, the way it always was.")
	await _narrate("The baker finishes her loaf. The child finds his boat. Nobody asks what time it is.")
	await _say("Gran", "You're up late.")
	await _say("Eli", "I couldn't sleep.")
	await _narrate("She looks at the lantern, and then at him, for a long moment.")
	await _say("Gran", "No. Nor could I, at your age.")
	await _narrate("No one was lost in Wickmere that winter, or the next.")
	await GameManager.fade(true, 2.0)
	await _narrate("Some nights Eli stands close to the glass, and tells it what day it is.")
	await _narrate("THE END. The Lantern Restored")
	await GameManager.go_to(GameManager.MENU)


func _ending_freed() -> void:
	await _narrate("Eli opens his hands, and the three flames go out like birds.")
	await _say("Hollin", "Thank you for asking.")
	await _narrate("In the square, people are standing in wet grass, looking at their own fingers.")
	await _say("Gran", "You let it go.")
	await _say("Eli", "You did first.")
	await _narrate("The forest came back to the edge of the houses by spring, and then a little further.")
	await _narrate("The first winter was hard. They lost the roof of the bakery, and most of the apples, and old Tam.")
	await _narrate("They learned to stack wood. They learned to keep watch, and to sing while they did it.")
	await GameManager.fade(true, 2.0)
	await _narrate("Nobody in Wickmere closes the shutters at night any more. There is too much to see.")
	await _narrate("THE END. The Spirit Freed")
	await GameManager.go_to(GameManager.MENU)
