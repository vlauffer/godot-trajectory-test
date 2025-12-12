extends Line2D
@export var black_hole_strength: float = 3500.0
@export var gravity: float = 980.0
@export var frame_rate: float = 1.0/60.0
@export var length: float = 700.0
var last_force = []
@onready var Spawner = get_node("../Spawner")
@onready var GravityVortex = get_node("../GravityVortex")

func _physics_process(delta: float) -> void:
	
	if Input.is_action_just_released("space"):
		var circle = get_tree().get_first_node_in_group("circle")
		
		clear_points()
		var mouse_pos = get_global_mouse_position()
		
		var sim_pos = circle.position
		var sim_velocity = circle.linear_velocity
		var mass = circle.mass
		var linear_damp = circle.linear_damp
		
		global_position = sim_pos
		
		var physics_delta = get_physics_process_delta_time()
		
		for i in range(length):
			var dir = mouse_pos - sim_pos
			var dist = dir.length()
			
			if dist >      0:
				dir = dir.normalized()
				var gravity_force = dir * black_hole_strength
				sim_velocity += (gravity_force / mass) * physics_delta
			
			sim_velocity.y += gravity * physics_delta
			sim_velocity *= 1.0 / (1.0 + linear_damp * physics_delta)
			sim_pos += sim_velocity * physics_delta
			add_point(sim_pos - global_position)
			last_force.append(sim_pos - global_position)
