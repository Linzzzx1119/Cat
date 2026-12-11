extends Node2D

var cat_scene = [preload("res://Cat/catplayer_2.tscn"),preload("res://Cat/catplayer_3.tscn"),preload("res://Cat/catplayer.tscn")]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var cat_number = GameData.selected_cat
	if cat_number < 1 or cat_number > 4:
		cat_number = 1
	var selected_cat = cat_scene[cat_number - 1].instantiate()
	add_child(selected_cat)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
