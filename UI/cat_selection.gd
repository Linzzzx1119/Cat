extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://UI/menu.tscn")


func _on_虎斑猫_pressed() -> void:
	GameData.selected_cat = 1


func _on_橘猫_pressed() -> void:
	GameData.selected_cat = 2


func _on_暹罗猫_pressed() -> void:
	GameData.selected_cat = 3


func _on_布偶猫_pressed() -> void:
	GameData.selected_cat = 4
