extends Node2D

var cat_scene = [preload("res://Cat/catplayer_2.tscn"),
preload("res://Cat/catplayer.tscn"),
preload("res://Cat/catplayer_3.tscn"),
preload("res://Cat/catplayer_4.tscn")]
# Called when the node enters the scene tree for the first time.
var fish_count := 0
var star_count := 0
var distance := 0.0

func _ready() -> void:
	var cat_number = GameData.selected_cat
	if cat_number < 1 or cat_number > 4:
		cat_number = 1
	var selected_cat = cat_scene[cat_number - 1].instantiate()
	add_child(selected_cat)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func set_fish_count(new_fish_count: int) -> void:
	fish_count = new_fish_count
	print(fish_count)
	get_tree().root.get_node("Main/fish count").text = "Fish count = " + str(fish_count)
	
func set_star_count(new_star_count: int) -> void:
	star_count = new_star_count
	get_tree().root.get_node("Main/Star count").text = "Star count = " + str(star_count)

func _on_walk_cat_area_entered(area: Area2D) -> void:
	if area.is_in_group("Fish"):
		set_fish_count(fish_count + 1)
		
	if fish_count > 1:
		set_star_count(star_count+1)
	elif fish_count > 5:
		set_star_count(star_count+2)
	
func _on_jump_cat_area_entered(area: Area2D) -> void:
	if area.is_in_group("Fish"):
		set_fish_count(fish_count + 1)
		
	if fish_count > 1:
		set_star_count(star_count == 1)
	elif fish_count > 5:
		set_star_count(star_count == 2)
