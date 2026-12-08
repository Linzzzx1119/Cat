extends Node2D

var walk_cat3
var jump_cat3

func _ready():
	walk_cat3 = get_node("WalkCat3")
	jump_cat3 = get_node("JumpCat3")
	jump_cat3.visible = false

func _process(delta):
	if Input.is_action_pressed("ui_accept"):
		walk_cat3.visible = false
		walk_cat3.monitoring = false
		walk_cat3.monitorable = false

		jump_cat3.visible = true
		jump_cat3.monitoring = true
		jump_cat3.monitorable = true
	else:
		walk_cat3.visible = true
		walk_cat3.monitoring= true
		walk_cat3.monitorable = true

		jump_cat3.visible = false
		jump_cat3.monitoring = false
		jump_cat3.monitorable = false
