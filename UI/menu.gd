extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_choose_cat_button_pressed() -> void:
	get_tree().change_scene_to_file("res://UI/cat_selection.tscn")


func _on_choose_map_button_pressed() -> void:
	get_tree().change_scene_to_file("res://UI/map_selection.tscn")


func _on_start_pressed() -> void:
	if GameData.selected_map == "undersea":
		get_tree().change_scene_to_file("res://main_under_sea.tscn")
	elif GameData.selected_map == "seashore":
		get_tree().change_scene_to_file("res://main_seashore.tscn")
