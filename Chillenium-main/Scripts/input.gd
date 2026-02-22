extends Node2D

var alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
@onready var letters = {"A": false, "B": false, "C": false, "D": false, "E": false,
				"F": false, "G": false, "H": false, "I": false,
				"J": false, "K": false, "L": false, "M": false,
				"N": false, "O": false, "P": false, "Q": false,
				"R": false, "S": false, "T": false, "U": false,
				"V": false, "W": false, "X": false, "Y": false, "Z": false}
				
@onready var key_to_letters = {KEY_A : "A", KEY_B : "B", KEY_C : "C", KEY_D : "D", KEY_E : "E",
					KEY_F : "F", KEY_G : "G", KEY_H : "H", KEY_I : "I",
					KEY_J : "J", KEY_K : "K", KEY_L : "L", KEY_M : "M",
					KEY_N : "N", KEY_O : "O", KEY_P : "P", KEY_Q : "Q",
					KEY_R : "R", KEY_S : "S", KEY_T : "T", KEY_U : "U",
					KEY_V : "V", KEY_W : "W", KEY_X : "X", KEY_Y : "Y", KEY_Z : "Z"}

signal pressed
var just_pressed = false



var pass_to_update = {"key_pressed": ""}


	
func _input(event: InputEvent) -> void:
	var input_string = event.as_text()
	
	if event is InputEventKey:
		if key_to_letters.has(event.keycode):
			
			var key = key_to_letters[event.keycode]
			var letter = letters[key]
			
			if event.pressed:
				if letters[key] == false:
					
					just_pressed = true
				else:
					just_pressed = false
					
				if just_pressed:
					pressed.emit()
				letters[key] = true
			
			else:
				
				letters[key] = false
				
			
			#print(key)
			#print(letter)	
