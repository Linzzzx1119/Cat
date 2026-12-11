extends Node2D

var distance := 0.0
var scroll_speed := 500
var obstacle_scenes = [
	preload("res://volleyball.tscn"),
	preload("res://sand castle.tscn"),
	preload("res://shells.tscn"),
	preload ("res://dead fish.tscn")
]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
@warning_ignore("unused_parameter")
func _process(delta: float) -> void:
	distance += scroll_speed * delta
	var distance_show := int(distance/250.0)
	get_node("Distance").text = "Distance = " + str(distance_show)


func _on_obstacles_timer_timeout() -> void:
	var selected_scene=obstacle_scenes.pick_random()
	var obstacle=selected_scene.instantiate()
	add_child(obstacle)
	obstacle.position=Vector2(1200,500)
	get_node("obstacles Timer").wait_time = randf_range(2.5, 3.0)
	
	if selected_scene==preload("res://volleyball.tscn"):
		obstacle.position=Vector2(1200,300)
	else:
		obstacle.position=Vector2(1200,500)
