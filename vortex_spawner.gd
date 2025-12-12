extends Node2D
var Vortex = preload("res://gravity_vortex.tscn")
	
func _input(event: InputEvent) -> void:
	if event.is_action_released("space"):
		var instance = Vortex.instantiate()
		instance.position = get_global_mouse_position()
		get_tree().current_scene.add_child(instance)
		
