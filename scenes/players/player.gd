
extends CharacterBody3D

const SPEED := 5.0
const ACCELERATION := 20.0
const GRAVITY := 20.0
const ROTATION_SPEED := 12.0

@onready var visuals: Node3D = $Visuals


func _physics_process(delta: float) -> void:
	var input_dir := Input.get_vector(
		"move_left",
		"move_right",
		"move_forward",
		"move_back"
	)

	var direction := Vector3.ZERO
	var camera := get_viewport().get_camera_3d()

	if camera:
		var forward := -camera.global_basis.z
		var right := camera.global_basis.x

		forward.y = 0
		right.y = 0

		forward = forward.normalized()
		right = right.normalized()

		direction = (
			right * input_dir.x +
			forward * -input_dir.y
		).normalized()
	else:
		direction = Vector3(input_dir.x, 0, input_dir.y).normalized()

	# Movement
	velocity.x = move_toward(
		velocity.x, direction.x * SPEED, ACCELERATION * delta
	)
	velocity.z = move_toward(
		velocity.z, direction.z * SPEED, ACCELERATION * delta
	)

	# Rotate towards movement direction
	if direction.length() > 0.1:
		var target_rotation := atan2(-direction.x, -direction.z)
		visuals.rotation.y = lerp_angle(
			visuals.rotation.y,
			target_rotation,
			ROTATION_SPEED * delta
		)

	# Gravity
	if not is_on_floor():
		velocity.y -= GRAVITY * delta
	else:
		velocity.y = 0

	move_and_slide()
