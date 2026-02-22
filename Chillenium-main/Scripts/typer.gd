extends Node
class_name Typer

var active = false
@export var jutsu : Array = [false, "yay"]
var current_letter_index : int = 0
var jutsu_index : int = 0
var move_jutsu_index = false
var hold = false

@export_category("Time")
@export var display_timer: Label
@export var time_per_letter: float = 1
@onready var timer : float = time_per_letter
@export var time_between_words = 1.0

@export_category("Score")
@export var score_per_letter: float
@export var score_per_word: float
@export var score_per_jutsu: float

@export var penalty_per_mistake: float
@export var penalty_per_failure: float
@export var max_mistakes: int

var success = true

@export var display_text: Label

@export_category("Sound")

@export var typing_sound : AudioStream

var game_master: GameMaster
var just_pressed = false

func _ready() -> void:
	KeyboardInput.pressed.connect(just_pressed_true)
	KeyboardInput.pressed.connect(play_sound_effect.bind(typing_sound, 0))
	
	
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:

	
	if Input.is_action_just_pressed("ui_accept"):
		active = true
	
	if active:
		if typeof(jutsu[jutsu_index]) == TYPE_BOOL:
			print("yay!")
			hold = jutsu[jutsu_index]
			jutsu_index += 1
			current_letter_index = 0
			if hold:
				timer = time_per_letter * 3
			else:
				timer = time_per_letter
				#fuck
			return
			
		timer -= delta
		display_timer.text = str(snapped(timer, 0.01))
		
		
		
		var next_letter = jutsu[jutsu_index][current_letter_index]
		
		if timer <= 0:
			
			success = false	
			
			complete_move()
			return
		
		#print(next_letter)
		
		if hold:
			display_text.text = jutsu[jutsu_index]
			var can_move = true
			for i in len(jutsu[jutsu_index]):
				if !KeyboardInput.letters[jutsu[jutsu_index][i].to_upper()]:
					can_move = false
			if can_move:
				move_jutsu_index = true
				
		else:
			
			for letter in KeyboardInput.alphabet:
				if KeyboardInput.letters[letter] and letter != next_letter and just_pressed:
					
					game_master.change_confidence(-penalty_per_mistake)
					
			display_text.text = next_letter
			
			if KeyboardInput.letters[next_letter.to_upper()] and just_pressed:
				
				game_master.change_confidence(score_per_letter + penalty_per_mistake)
				
				if current_letter_index < len(jutsu[jutsu_index]) - 1:
					current_letter_index += 1
					timer = time_per_letter
				else:
					move_jutsu_index = true
					
				
					
		if move_jutsu_index:
				if jutsu_index == len(jutsu) - 1:
					success = true
					complete_move()
					return
			
				if jutsu[jutsu_index + 2] and move_jutsu_index:
					#if KeyboardInput.letters[jutsu[jutsu_index + 2][0].to_upper()] == false:
						
						game_master.change_confidence(score_per_word)
						jutsu_index += 1
						print("moving jutsu")
						current_letter_index = 0
						move_jutsu_index = false
	just_pressed = false		
			
func complete_move():
	if success:
		game_master.change_confidence(score_per_jutsu)
	else:
		game_master.change_confidence(-penalty_per_failure)
	print("good job")
	current_letter_index = 0
	jutsu_index = 0
	move_jutsu_index = false
	active = false
	display_text.text = ""
	display_timer.text = ""
	game_master.player_hand.populate_abilities()
	
func just_pressed_true():
	just_pressed = true
	
func play_sound_effect(sound_effect, volume):
	var sound_player:=SoundEffectPlayer.new()
	add_child(sound_player)
	sound_player.stream = sound_effect
	sound_player.volume_db = volume
	sound_player.play()	
