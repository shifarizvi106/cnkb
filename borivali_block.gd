
extends Node3D

const BUILDING_SCENE = preload("res://scripts/world/borivali_building.tscn")

func _ready() -> void:
	generate_block()


func generate_block() -> void:
	for i in range(2):
		var building = BUILDING_SCENE.instantiate()

		building.name = "NeighbourBuilding_%d" % i
		building.position = Vector3(-12.0 + i * 24.0, 0, 0)

		add_child(building)
