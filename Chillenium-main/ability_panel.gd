extends NinePatchRect
class_name AbilityCard

@export var name_lable: Label
@export var description_label: Label
@export var difficulty_label: Label

@export_category("Text Entries")
@export var ability_name : String
@export var description : String

@export var ability: Ability
@onready var game_master: GameMaster = $"../../.."
@onready var select_sound:= load("res://Sound/box-crash-106687.mp3")

var mouse_hovering = false

func _ready() -> void:
	
	
	mouse_entered.connect(hover)
	mouse_exited.connect(unhover)
	
func initialize_card():
	ability_name = ability.ability_name
	description = ability.ability_desc
	name_lable.text = ability_name
	description_label.text = description
	difficulty_label.text = ability.difficulty_desc

func _input(event: InputEvent) -> void:
	
	if mouse_hovering:
		if event is InputEventMouseButton and event.is_pressed() and !game_master.typer.active:
			select()
			
func select():
	game_master.typer.jutsu = ability.jutsu
	game_master.typer.time_per_letter = ability.time_per_letter
	game_master.typer.time_between_words = ability.time_between_words
	game_master.typer.score_per_letter = ability.score_per_letter
	game_master.typer.score_per_word = ability.score_per_word
	game_master.typer.score_per_jutsu = ability.score_per_jutsu
	game_master.typer.penalty_per_mistake = ability.penalty_per_mistake
	game_master.typer.penalty_per_failure = ability.penalty_per_failure
	game_master.typer.max_mistakes = ability.max_mistakes
	SoundManager.play_sound_effect(select_sound, 0)
	game_master.typer.active = true
func hover():
	mouse_hovering = true

func unhover():
	mouse_hovering = false
	
