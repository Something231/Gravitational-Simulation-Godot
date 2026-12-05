class_name GravityBody
extends Node3D
const G: float = 6.67428 * (10**(-11))
const Au: int = 149597870700
const invAu: float = 1/Au

@export_group("Physical Properties")
@export var mass: float = 1.0
@export var mass_mult: float = 1.0
@export var radius: float = 1.0
@export var initial_velocity: Vector3 = Vector3.ZERO
@export var velocity: Vector3 = Vector3.ZERO
@export var acceleration: Vector3 = Vector3.ZERO
var temp_force: Vector3 = Vector3.ZERO
var unscaled_position: Vector3 = Vector3.ZERO

@export_group("Visual Properties")
@export var body_color: Color = Color.ORANGE_RED

func resolve_position(mult:float):
	unscaled_position = unscaled_position + velocity * mult + 0.5 * acceleration * (mult**2)
	position = unscaled_position * 10 * invAu

func resolve_force(bodies):
	for b in bodies:
		var magnitude:float = (b.position-position).length()
		if magnitude != 0:
			var grav:float = (G * (b.mass * 10**b.mass_mult * mass * 10**mass_mult)) / (magnitude**2)
			temp_force = self.temp_force + grav * ((b.position-position) / magnitude)

func resolve_velocity(mult):
	var new_acceleration = temp_force / (mass* 10**mass_mult)
	velocity = velocity + 0.5*(acceleration + new_acceleration)*mult
	temp_force = Vector3.ZERO
	acceleration = new_acceleration

func _ready():
	add_to_group("Gravity_Affected")
	velocity = initial_velocity
	unscaled_position = position * Au / 10
	var mesh: MeshInstance3D = $MeshInstance3D
	var collision: CollisionShape3D = $Area3D/CollisionShape3D
	mesh.mesh.radius = radius
	mesh.mesh.height = radius*2
	var material: StandardMaterial3D = StandardMaterial3D.new()
	material.albedo_color = body_color
	mesh.material_override = material
	collision.shape.radius = radius
