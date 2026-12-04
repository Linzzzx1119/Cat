extends Node2D

var walk_sprite
var jump_sprite

func _ready():
	walk_sprite = get_node("WalkCat/Sprite2D")
	jump_sprite = get_node("JumpCat/Sprite2D")
	jump_sprite.visible = false

func _process(delta):
	if Input.is_action_pressed("ui_accept"):
		walk_sprite.visible = false
		jump_sprite.visible = true
	else:
		walk_sprite.visible = true
		jump_sprite.visible = false
