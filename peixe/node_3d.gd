extends Node3D

@export var fish_5: Node3D
@export var audio_stream_player: AudioStreamPlayer
#
var current_value: float = 0.0
@export var smooth_speed: float = 10.0

func _ready() -> void:
	var anim_nadando = fish_5.get_node("AnimationPlayer")
	anim_nadando.play("base")

func _process(delta: float) -> void:
	
	if audio_stream_player.is_playing():
		fish_5.rotation.y += 0.01
	
	# #############################################
	var meshi = fish_5.get_node("fish")
	
	var bus = AudioServer.get_bus_index("Master")
	
	var db = AudioServer.get_bus_peak_volume_left_db(bus, 0)
	
	var linear_volume = db_to_linear(db)
	
	#meshi.set("blend_shapes/Key 2.002", linear_volume)
	
	var weight: float = 1.0 - exp(- smooth_speed * delta)
	current_value = lerp(current_value, linear_volume, weight)
	
	meshi.set("blend_shapes/Key 2.002", current_value)
	# ###########################################################

func _on_check_button_toggled(_toggled_on: bool) -> void: #tocar musica
	if !audio_stream_player.is_playing() and audio_stream_player.stream_paused != true:
		audio_stream_player.play()
		return
	
	audio_stream_player.stream_paused = !audio_stream_player.stream_paused
	
