extends Area2D
var Circle = preload("res://circle.tscn")

func _input(event: InputEvent) -> void:

	if event.is_action_pressed("space"):
		var instance = Circle.instantiate()
		instance.position = position
		get_tree().current_scene.add_child(instance)
