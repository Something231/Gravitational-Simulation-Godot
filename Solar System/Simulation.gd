extends Node

var all_bodies: Array[GravityBody] = []
@export var arb: float = 17520
var run_speed: float 
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().process_frame
	all_bodies.clear()
	for body in get_tree().get_nodes_in_group("Gravity_Affected"):
		all_bodies.append(body)
		if body.circular_start:
			body.initial_velocity = Vector3(0, 0, sqrt(body.G * body.sunmass / body.unscaled_position.length()))
			body.velocity = body.initial_velocity

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var run_speed: float = delta * arb * 60
	for b in all_bodies:
		b.resolve_position(run_speed)
	for b in all_bodies:
		b.resolve_force(all_bodies)
	for b in all_bodies:
		b.resolve_velocity(run_speed)
