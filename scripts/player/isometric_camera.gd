
extends Camera3D

@export var target: Node3D
@export var follow_speed := 8.0

var camera_offset := Vector3(18, 18, -18)

func _ready() -> void:
	projection = Camera3D.PROJECTION_ORTHOGONAL
	size = 24.0
	make_current()


func _process(delta: float) -> void:
	if target == null:
		return

	var desired_position := target.global_position + camera_offset

	global_position = global_position.lerp(
		desired_position,
		1.0 - exp(-follow_speed * delta)
	)

	look_at(target.global_position + Vector3(0, 1, 0))
