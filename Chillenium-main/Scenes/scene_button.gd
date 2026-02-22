extends Button

@export_file_path(".tscn") var scene_path
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	button_down.connect(load_scene)


func load_scene():
	SceneTransition.scene_transition(scene_path)
