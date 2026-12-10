extends Node2D

var distance := 0.0
var obstacle_scene=preload("res://volleyball.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
@warning_ignore("unused_parameter")
func _process(delta: float) -> void:
	pass


func _on_obstacles_timer_timeout() -> void:
	var obstacle=obstacle_scene.instantiate()
	add_child(obstacle)
	obstacle.position=Vector2(1200,500)
	get_node("obstacles Timer").wait_time = randf_range(1.5, 3.0)
