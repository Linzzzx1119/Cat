extends Area2D

var speed:= 0.0
func _ready() -> void:
	var tween := create_tween()
	tween.set_trans(Tween.TRANS_QUAD)
	tween.tween_property(get_node("Sprite2D"), "position", Vector2(0, -15), 1.15)
	tween.tween_property(get_node("Sprite2D"), "position", Vector2(0, 0), 1.13)
	tween.set_loops()

func _process(delta: float) -> void:
	position.x -= speed * delta

func _on_area_entered(area: Area2D) -> void:
	queue_free()
