extends Node2D

var walk_cat3
var jump_cat3

func _ready():
	walk_cat3 = get_node("WalkCat3/Sprite2D")
	jump_cat3 = get_node("JumpCat3/Sprite2D")
	jump_cat3.visible = false

func _process(delta):
	if Input.is_action_pressed("ui_accept"):
		walk_cat3.visible = false
		walk_cat3.get_parent().monitoring = false
		walk_cat3.get_parent().monitorable = false

		jump_cat3.visible = true
		jump_cat3.get_parent().monitoring = true
		jump_cat3.get_parent().monitorable = true
	else:
		walk_cat3.visible = true
		walk_cat3.get_parent().monitoring = true
		walk_cat3.get_parent().monitorable = true

		jump_cat3.visible = false
		jump_cat3.get_parent().monitoring = false
		jump_cat3.get_parent().monitorable = false
