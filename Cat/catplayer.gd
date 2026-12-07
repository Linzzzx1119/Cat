extends Node2D

var walk_cat
var jump_cat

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
