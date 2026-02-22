extends Control
class_name GameMaster

@export var confidence_max = 100
@onready var confidence = confidence_max / 2
@export var typer: Typer
@export var player_hand: Control
@export var confidence_bar: ProgressBar
@export var sound_player:=AudioStreamPlayer2D.new()
var multiplier: float = 1.0

func _ready() -> void:
	typer.game_master = self
	confidence_bar.max_value = confidence_max
	confidence_bar.value = confidence
	
func change_confidence(amount):
	confidence += amount
	confidence_bar.value = confidence
	
	if confidence <= 0:
		SceneTransition.scene_transition("res://Scenes/lose_screen.tscn")
	elif confidence >+ confidence_max:
		SceneTransition.scene_transition("res://Scenes/win_screen.tscn")
		
		
func play_sound(sound_effect, volume):
	sound_player.stream = sound_effect
	sound_player.volume_db = volume
	sound_player.play()
			
	#print(confidence)
