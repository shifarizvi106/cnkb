
extends StaticBody3D

# CNKB - Borivali Building Generator

const BUILDING_WIDTH := 10.0
const BUILDING_DEPTH := 8.0
const BUILDING_HEIGHT := 9.0


func _ready() -> void:
	build()


func create_material(hex_colour: String) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = Color(hex_colour)
	return material


func add_box(
	object_name: String,
	dimensions: Vector3,
	location: Vector3,
	material: Material
) -> void:
	var mesh_instance := MeshInstance3D.new()
	mesh_instance.name = object_name

	var mesh := BoxMesh.new()
	mesh.size = dimensions

	mesh_instance.mesh = mesh
	mesh_instance.position = location
	mesh_instance.material_override = material

	add_child(mesh_instance)


func build() -> void:
	# Materials
	var wall := create_material("#D9A77B")
	var glass := create_material("#547F91")
	var balcony := create_material("#E6C8A5")
	var railing := create_material("#493F3B")
	var shop := create_material("#D9B84F")
	var roof := create_material("#B7A18B")

	# Main building body
	add_box(
		"BuildingBody",
		Vector3(BUILDING_WIDTH, BUILDING_HEIGHT, BUILDING_DEPTH),
		Vector3(0, 4.5, 0),
		wall
	)

	# Ground floor shops
	for i in range(2):
		var x: float = -2.5 + i * 5.0

		add_box(
			"ShopFront_%d" % i,
			Vector3(3.8, 2.4, 0.12),
			Vector3(x, 1.5, -4.06),
			shop
		)

		add_box(
			"ShopShutter_%d" % i,
			Vector3(2.8, 1.8, 0.08),
			Vector3(x, 1.4, -4.15),
			railing
		)

	# Residential floors
	for floor_index in range(2):
		var y: float = 5.1 + floor_index * 3.0
		var balcony_y: float = 4.0 + floor_index * 3.0

		for side in range(2):
			var x: float = -2.5 + side * 5.0

			# Windows
			add_box(
				"Window_%d_%d" % [floor_index, side],
				Vector3(1.5, 1.6, 0.12),
				Vector3(x, y, -4.07),
				glass
			)

			# Balcony floors
			add_box(
				"BalconyFloor_%d_%d" % [floor_index, side],
				Vector3(3.0, 0.18, 1.2),
				Vector3(x, balcony_y, -4.6),
				balcony
			)

			# Balcony railings
			add_box(
				"BalconyRail_%d_%d" % [floor_index, side],
				Vector3(3.0, 0.8, 0.12),
				Vector3(x, balcony_y + 0.45, -5.15),
				railing
			)

			# AC units
			add_box(
				"AC_%d_%d" % [floor_index, side],
				Vector3(0.8, 0.45, 0.4),
				Vector3(x + 1.1, y - 0.7, -4.3),
				roof
			)

	# Rooftop water tanks
	for i in range(2):
		add_box(
			"WaterTank_%d" % i,
			Vector3(1.5, 1.5, 1.5),
			Vector3(-2.5 + i * 5.0, 9.75, 0),
			roof
		)

	# Building collision
	var collision := CollisionShape3D.new()
	collision.name = "BuildingCollision"

	var shape := BoxShape3D.new()
	shape.size = Vector3(
		BUILDING_WIDTH,
		BUILDING_HEIGHT,
		BUILDING_DEPTH
	)

	collision.shape = shape
	collision.position = Vector3(0, 4.5, 0)

	add_child(collision)
