extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://UI/menu.tscn")


func _on_海边_pressed() -> void:
	GameData.selected_map = "seashore"


func _on_海底_pressed() -> void:
	GameData.selected_map = "undersea"
