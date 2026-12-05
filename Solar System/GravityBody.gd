class_name GravityBody
extends Node3D

@export_group("Physical Properties")
@export var mass: float = 1.0
@export var radius: float = 1.0
@export var initial_velocity: Vector3 = Vector3.ZERO
@export var velocity: Vector3 = Vector3.ZERO
@export var acceleration: Vector3 = Vector3.ZERO

@export_group("Visual Properties")
@export var body_color: Color = Color.ORANGE_RED

func _ready():
	add_to_group("Gravity_Affected")
	velocity = initial_velocity
	var mesh: MeshInstance3D = $MeshInstance3D
	var collision: CollisionShape3D = $Area3D/CollisionShape3D
	mesh.mesh.radius = radius
	mesh.mesh.height = radius*2
	mesh.mesh.albedo_color = body_color
	collision.shape.radius = radius
