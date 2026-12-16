extends Node2D

var distance := 0.0
var scroll_speed := 500
var obstacle_scenes = [
	preload("res://volleyball.tscn"),
	preload("res://sand castle.tscn"),
	preload("res://shells.tscn"),
	preload ("res://dead fish.tscn"),
	preload("res://orange coral.tscn"),
	preload("res://purple coral.tscn"),
	preload("res://seaweed.tscn"),
	] 
	
var fish_scenes = [
	preload("res://assets/fishes/fish1.tscn"),
	preload("res://assets/fishes/fish2.tscn")
	]
	
var obstacle_queue=[]
var min_gap=400
var spawn_distance=400
var distance_since_spawn = 400
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
@warning_ignore("unused_parameter")
func _process(delta: float) -> void:
	distance += scroll_speed * delta
	var distance_show := int(distance/250.0)
	get_node("Distance").text = "Distance = " + str(distance_show)
	distance_since_spawn += scroll_speed * delta
	


func _on_obstacles_timer_timeout() -> void:
	var selected_scene=obstacle_scenes.pick_random()
	var obstacle=selected_scene.instantiate()
	obstacle.speed=scroll_speed
	obstacle.position=Vector2(1200,500)
	get_node("obstacles Timer").wait_time = randf_range(2.5, 3.0)
	
	if can_spawn() == false:
		return
	if selected_scene==preload("res://volleyball.tscn"):
		obstacle.position=Vector2(1200,300)
	else:
		obstacle.position=Vector2(1200,500)
	add_child(obstacle)
	distance_since_spawn=0

func _on_obstacle_timer_timeout() -> void:
	if can_spawn()==false:
		return
		
	var selected_scene=obstacle_scenes.pick_random()
	var obstacle=selected_scene.instantiate()
	obstacle.position=Vector2(1200,500)
	get_node("Obstacle timer").wait_time = randf_range(2.5, 3.0)
	
	if selected_scene==preload("res://shells.tscn"):
		obstacle.position=Vector2(1200,300)
	else:
		obstacle.position=Vector2(1200,500)
	add_child(obstacle)
	distance_since_spawn=0
func can_spawn():
	for obstacle in get_tree().get_nodes_in_group("obstacles"):
		if 1200 - obstacle.position.x < 600:
			return false
	return true 


func _on_fish_timer_timeout() -> void:
	var selected_fish = fish_scenes.pick_random()
	var fish = selected_fish.instantiate()
	add_child(fish)
	fish.position = Vector2(1200, randf_range(330,505))
	fish.speed = scroll_speed
	get_tree().current_scene.get_node("Fish Timer").wait_time = randf_range(1.8,2)
	
