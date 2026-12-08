extends Node2D

var walk_cat2
var jump_cat2

func _ready():
	walk_cat2 = get_node("WalkCat2/Sprite2D")
	jump_cat2 = get_node("JumpCat2/Sprite2D")
	jump_cat2.visible = false

func _process(delta):
	if Input.is_action_pressed("ui_accept"):
		walk_cat2.visible = false
		walk_cat2.get_parent().monitoring = false
		walk_cat2.get_parent().monitorable = false

		jump_cat2.visible = true
		jump_cat2.get_parent().monitoring = true
		jump_cat2.get_parent().monitorable = true
	else:
		walk_cat2.visible = true
		walk_cat2.get_parent().monitoring = true
		walk_cat2.get_parent().monitorable = true

		jump_cat2.visible = false
		jump_cat2.get_parent().monitoring = false
		jump_cat2.get_parent().monitorable = false
