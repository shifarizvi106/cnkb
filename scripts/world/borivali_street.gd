
extends Node3D

# CNKB - Borivali Street Environment Generator

func _ready() -> void:
	build_street()


func material(hex: String) -> StandardMaterial3D:
	var mat := StandardMaterial3D.new()
	mat.albedo_color = Color(hex)
	mat.roughness = 1.0
	return mat


func box(
	obj_name: String,
	size: Vector3,
	pos: Vector3,
	mat: Material
) -> void:
	var instance := MeshInstance3D.new()
	instance.name = obj_name

	var mesh := BoxMesh.new()
	mesh.size = size

	instance.mesh = mesh
	instance.material_override = mat
	instance.position = pos
	add_child(instance)


func cylinder(
	obj_name: String,
	radius: float,
	height: float,
	pos: Vector3,
	mat: Material
) -> void:
	var instance := MeshInstance3D.new()
	instance.name = obj_name

	var mesh := CylinderMesh.new()
	mesh.top_radius = radius
	mesh.bottom_radius = radius
	mesh.height = height

	instance.mesh = mesh
	instance.material_override = mat
	instance.position = pos
	add_child(instance)


func build_street() -> void:
	var red := material("#B94F39")
	var yellow := material("#E5B94D")

	var dark := material("#353638")
	var metal := material("#55575A")
	var wood := material("#95643D")
	var green := material("#55775A")
	var white := material("#E8E1D3")

	# SHOP AWNINGS
	for i in range(2):
		var x := -2.5 + i * 5.0

		box(
			"ShopAwning_%d" % i,
			Vector3(3.8, 0.18, 1.0),
			Vector3(x, 2.8, -4.65),
			red if i == 0 else yellow
		)

	# SHOP SIGNBOARDS
	box("IraniSign", Vector3(3.5, 0.65, 0.15),
		Vector3(-2.5, 3.45, -4.15), red)

	box("KiranaSign", Vector3(3.5, 0.65, 0.15),
		Vector3(2.5, 3.45, -4.15), green)

	# ROAD LANE MARKINGS
	for i in range(5):
		box(
			"RoadMarking_%d" % i,
			Vector3(2.0, 0.025, 0.12),
			Vector3(-12.0 + i * 6.0, 0.055, -10.0),
			white
		)

	# ELECTRICITY POLES
	for i in range(2):
		var x := -14.0 + i * 28.0

		box(
			"ElectricPole_%d" % i,
			Vector3(0.18, 7.0, 0.18),
			Vector3(x, 3.5, -5.5),
			wood
		)

		box(
			"ElectricCrossarm_%d" % i,
			Vector3(1.2, 0.12, 0.12),
			Vector3(x, 6.5, -5.5),
			wood
		)

	# OVERHEAD ELECTRIC WIRES
	for i in range(3):
		box(
			"ElectricWire_%d" % i,
			Vector3(28.0, 0.035, 0.035),
			Vector3(0, 6.7 + i * 0.25, -5.5),
			dark
		)

	# ROADSIDE STALL
	box("StallCounter", Vector3(2.2, 1.0, 1.0),
		Vector3(7.0, 0.65, -6.0), wood)

	box("StallRoof", Vector3(2.6, 0.15, 1.4),
		Vector3(7.0, 2.0, -6.0), red)

	for i in range(3):
		box(
			"StallCrate_%d" % i,
			Vector3(0.55, 0.55, 0.55),
			Vector3(6.3 + i * 0.7, 0.3, -6.65),
			yellow if i % 2 == 0 else green
		)

	# PARKED SCOOTER - STYLISED BLOCKOUT
	box("ScooterBody", Vector3(1.4, 0.5, 0.45),
		Vector3(-8.0, 0.65, -6.0), red)

	box("ScooterSeat", Vector3(0.7, 0.15, 0.4),
		Vector3(-8.0, 1.0, -6.0), dark)

	box("ScooterHandle", Vector3(0.7, 0.12, 0.12),
		Vector3(-7.35, 1.25, -6.0), metal)

	for i in range(2):
		var x := -8.6 + i * 1.2
		cylinder(
			"ScooterWheel_%d" % i,
			0.35,
			0.16,
			Vector3(x, 0.35, -6.0),
			dark
		)

	# SMALL STREET DETAILS
	box("StreetBin", Vector3(0.55, 0.9, 0.55),
		Vector3(10.0, 0.45, -6.1), green)

	box("ShopCrate", Vector3(0.7, 0.6, 0.7),
		Vector3(-5.8, 0.3, -5.9), wood)
