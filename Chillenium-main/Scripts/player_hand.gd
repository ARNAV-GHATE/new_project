extends Control
class_name PlayerHand

var ability_cards : Array


func _ready() -> void:
	ability_cards = get_child(0).get_children()
	print(ability_cards)
	populate_abilities()
	

func populate_abilities():
	var abilities = []
	var abilitiy_dir = DirAccess.open("res://Abilities")
	for file in abilitiy_dir.get_files():
		abilities.append(load("res://Abilities/" + file))
	
	var previous_indecies = []
	for card in ability_cards:
		var rand = randi_range(0, len(abilities) - 1)
		
		while previous_indecies.has(rand):
			rand = randi_range(0, len(abilities) - 1)
		
		card.ability = abilities[rand]
		card.initialize_card()
		print(abilities[rand])
		previous_indecies.append(rand)
	
