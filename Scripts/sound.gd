extends Node
## Music and sound effects. Use: Sound.play("chime")

const FADE_SECONDS := 1.2
const MUSIC := {
	"res://Scenes/Forest.tscn": "music_forest",
	"res://Scenes/Shrine.tscn": "music_shrine",
}

var track := ""
var _music: AudioStreamPlayer
var _effects: Array[AudioStreamPlayer] = []


func _ready() -> void:
	for i in 8:
		var player := AudioStreamPlayer.new()
		add_child(player)
		_effects.append(player)


func play(effect: String, volume_db := 0.0, vary := 0.0) -> void:
	for player in _effects:
		if not player.playing:
			player.stream = load("res://Assets/Audio/%s.ogg" % effect)
			player.volume_db = volume_db
			player.pitch_scale = 1.0 + randf_range(-vary, vary)
			player.play()
			return


## The village theme plays anywhere that is not listed in MUSIC.
func play_scene(path: String) -> void:
	if path == GameManager.ENDING:
		play_music("music_freed" if GameManager.has_flag("ending_freed") else "music_restored")
	else:
		play_music(MUSIC.get(path, "music_village"))


func play_music(new_track: String) -> void:
	if new_track == track:
		return
	track = new_track
	if _music:
		var old := _music
		var fade_out := create_tween()
		fade_out.tween_property(old, "volume_db", -50.0, FADE_SECONDS)
		fade_out.tween_callback(old.queue_free)
	_music = AudioStreamPlayer.new()
	_music.stream = load("res://Assets/Audio/%s.ogg" % new_track)
	_music.stream.loop = true
	_music.volume_db = -30.0
	add_child(_music)
	_music.play()
	create_tween().tween_property(_music, "volume_db", 0.0, FADE_SECONDS)


func is_music_playing() -> bool:
	return _music != null and _music.playing
