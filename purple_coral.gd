extends Area2D

var speed=500

func _process(delta):
	position.x-=speed*delta 
	
	if position.x<-100:
		position.x=1200
		


func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("catplayer"):
		get_tree().change_scene_to_file("res://UI/game_over.tscn")
