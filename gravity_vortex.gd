extends Area2D
var bodies_in_zone: Array = []
@export var gravity_strength: float = 3500.0
var test_arr = []

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	for body in bodies_in_zone:
		if not is_instance_valid(body):
			continue
			
		var direction = position - body.position
		var distance = direction.length()
		if distance > 0:
			direction = direction.normalized()
			var gravity_force = direction * gravity_strength
			if body is RigidBody2D:
				print("applying force")
				body.apply_force(gravity_force)
				test_arr.append(body.position)
			elif body is CharacterBody2D:
				body.velocity += gravity_strength * delta

func _on_body_entered(body: Node2D) -> void:
	if body is RigidBody2D or body is CharacterBody2D:
		bodies_in_zone.append(body)

func _on_body_exited(body: Node2D) -> void:
	if body in bodies_in_zone:
		bodies_in_zone.erase(body)
		
func _input(event: InputEvent) -> void:
	if event.is_action_released("space"):
		set_physics_process(true)
