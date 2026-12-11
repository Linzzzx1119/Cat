extends Node2D

var walk_cat4
var jump_cat4
var fish_count := 0
var star_count := 0
var distance := 0.0 

func _ready():
	walk_cat4 = get_node("WalkCat4")
	jump_cat4= get_node("JumpCat4")
	jump_cat4.visible = false

func _process(delta):
	if Input.is_action_pressed("ui_accept"):
		walk_cat4.visible = false
		walk_cat4.monitoring = false
		walk_cat4.monitorable = false

		jump_cat4.visible = true
		jump_cat4.monitoring = true
		jump_cat4.monitorable = true
	else:
		walk_cat4.visible = true
		walk_cat4.monitoring= true
		walk_cat4.monitorable = true

		jump_cat4.visible = false
		jump_cat4.monitoring = false
		jump_cat4.monitorable = false
		
func set_fish_count(new_fish_count: int) -> void:
	fish_count = new_fish_count
	print(fish_count)
	get_tree().root.get_node("Main/fish count").text = "Fish count = " + str(fish_count)
	
		
func set_star_count(new_star_count: int) -> void:
	star_count = new_star_count
	get_tree().root.get_node("Main/Star count").text = "Star count = " + str(star_count)


func _on_walk_cat_3_area_entered(area: Area2D) -> void:
	if area.is_in_group("Fish"):
		set_fish_count(fish_count + 1)
		
	if fish_count > 1:
		set_star_count(star_count+1)
	elif fish_count > 5:
		set_star_count(star_count+2)

#connect signal

func _on_jump_cat_3_area_entered(area: Area2D) -> void:
	if area.is_in_group("Fish"):
		set_fish_count(fish_count + 1)
		
	if fish_count > 1:
		set_star_count(star_count == 1)
	elif fish_count > 5:
		set_star_count(star_count == 2)

#connect signal
