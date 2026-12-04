extends Area2D

var speed=50

func _process(delta):
	position.x-=speed*delta 
	
	if position.x<-100:
		position.x=randi_range(1200,1800)
