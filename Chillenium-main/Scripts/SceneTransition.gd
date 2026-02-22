extends Node


func scene_transition(new_scene_path):
	var fuck = load(new_scene_path)
	var instance = fuck.instantiate()
	get_tree().change_scene_to_packed(fuck)
