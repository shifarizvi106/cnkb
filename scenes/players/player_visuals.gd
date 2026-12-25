
extends Node3D

# CNKB - Modular Player Visuals
# Temporary procedural character; each part can be customised independently.

@export var skin_colour := Color("#C98F68")
@export var shirt_colour := Color("#B85C68")
@export var pants_colour := Color("#343B58")
@export var hair_colour := Color("#29232A")
@export var shoe_colour := Color("#29252A")

func _ready() -> void:
	build_character()


func make_material(colour: Color) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = colour
	return material


func add_box(
	part_name: String,
	size: Vector3,
	position: Vector3,
	colour: Color
) -> MeshInstance3D:
	var part := MeshInstance3D.new()
	part.name = part_name

	var mesh := BoxMesh.new()
	mesh.size = size
	part.mesh = mesh
	part.position = position
	part.material_override = make_material(colour)

	add_child(part)
	return part


func add_capsule(
	part_name: String,
	radius: float,
	height: float,
	position: Vector3,
	colour: Color
) -> MeshInstance3D:
	var part := MeshInstance3D.new()
	part.name = part_name

	var mesh := CapsuleMesh.new()
	mesh.radius = radius
	mesh.height = height
	part.mesh = mesh
	part.position = position
	part.material_override = make_material(colour)

	add_child(part)
	return part


func build_character() -> void:
	# Legs
	add_box("LeftLeg", Vector3(0.27, 0.65, 0.32),
		Vector3(-0.19, 0.48, 0), pants_colour)

	add_box("RightLeg", Vector3(0.27, 0.65, 0.32),
		Vector3(0.19, 0.48, 0), pants_colour)

	# Shoes
	add_box("LeftShoe", Vector3(0.3, 0.16, 0.43),
		Vector3(-0.19, 0.12, -0.06), shoe_colour)

	add_box("RightShoe", Vector3(0.3, 0.16, 0.43),
		Vector3(0.19, 0.12, -0.06), shoe_colour)

	# Torso
	add_capsule("Torso", 0.34, 0.85,
		Vector3(0, 1.2, 0), shirt_colour)

	# Arms
	add_box("LeftArm", Vector3(0.2, 0.68, 0.24),
		Vector3(-0.43, 1.18, 0), shirt_colour)

	add_box("RightArm", Vector3(0.2, 0.68, 0.24),
		Vector3(0.43, 1.18, 0), shirt_colour)

	# Hands
	add_capsule("LeftHand", 0.11, 0.22,
		Vector3(-0.43, 0.78, 0), skin_colour)

	add_capsule("RightHand", 0.11, 0.22,
		Vector3(0.43, 0.78, 0), skin_colour)

	# Head
	add_capsule("Head", 0.24, 0.55,
		Vector3(0, 1.95, 0), skin_colour)

	# Hair
	add_capsule("Hair", 0.25, 0.3,
		Vector3(0, 2.18, 0), hair_colour)
