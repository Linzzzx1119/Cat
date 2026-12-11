extends Node2D

var walk_cat
var jump_cat
var fish_count := 0
var star_count := 0
var distance := 0.0

func _ready():
	walk_cat = get_node("WalkCat/Sprite2D")
	jump_cat = get_node("JumpCat/Sprite2D")
	jump_cat.visible = false

@warning_ignore("unused_parameter")
func _process(delta):
	if Input.is_action_pressed("ui_accept"):
		walk_cat.visible = false
		walk_cat.get_parent().monitoring = false
		walk_cat.get_parent().monitorable = false

		jump_cat.visible = true
		jump_cat.get_parent().monitoring = true
		jump_cat.get_parent().monitorable = true
	else:
		walk_cat.visible = true
		walk_cat.get_parent().monitoring = true
		walk_cat.get_parent().monitorable = true

		jump_cat.visible = false
		jump_cat.get_parent().monitoring = false
		jump_cat.get_parent().monitorable = false
		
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
