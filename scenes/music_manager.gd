extends AudioStreamPlayer

const WORLD_1 = preload("res://assets/world1-theme.wav")
const WORLD_2 = preload("res://assets/world2theme.wav")
const WORLD_3 = preload("res://assets/world3-theme.wav")

#feel free to change these (lower volume by lowering float value)
@export_range(-15.0, 0.0, 1.0) var world1volume: float = -8.0
@export_range(-15.0, 0.0, 1.0) var world2volume: float = -6.0
@export_range(-15.0, 0.0, 1.0) var world3volume: float = -11.0

func _ready() -> void:
	get_tree().scene_changed.connect(_on_scene_changed)
	_on_scene_changed()
	#in the case that the track finshes, just play it again
	finished.connect(on_finished)


func _on_scene_changed() -> void:
	var current = get_tree().current_scene
	
	if current == null:
		return
		
	var path = current.scene_file_path
	
	if path.begins_with("res://scenes/levels/world_1/"):
		volume_db = world1volume
		play_music(WORLD_1)
	elif path.begins_with("res://scenes/levels/world_2/"):
		volume_db = world2volume
		play_music(WORLD_2)
	elif path.begins_with("res://scenes/levels/world_3/"):
		volume_db = world3volume
		play_music(WORLD_3)
	else:
		stop()
		stream = null
		

func play_music(track: AudioStream) -> void:
	if stream == track:
		return

	stop()
	stream = track
	
	
func start_music() -> void:
	if stream != null and not playing:
		play()
		
func on_finished() -> void:
	play()
