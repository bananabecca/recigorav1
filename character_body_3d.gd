extends CharacterBody3D

const SPEED = 5
const JUMP_FORCE = 5

const MIN_X = deg_to_rad(-40)
const MAX_X = deg_to_rad(10)

var rotationDirection
var offsetCamera

func _ready() -> void:
	offsetCamera = %camera.global_position - global_position

func _physics_process(delta: float) -> void:
	var input := Vector3.ZERO

	if !is_on_floor():
		velocity += get_gravity() * delta

	if is_on_floor() and Input.is_action_just_pressed("ui_accept"):
		velocity.y = JUMP_FORCE

	var direcao = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down") * SPEED
	velocity = Vector3(direcao.x, velocity.y, direcao.y).rotated(Vector3.UP, %camera.rotation.y)

	if Vector2(velocity.z, velocity.x).length() > 0:
		rotationDirection = Vector2(velocity.z, velocity.x).angle()
		rotation.y = lerp_angle(rotation.y, rotationDirection, delta * 15)

	move_and_slide()


	if Input.is_action_pressed("cameraRot+"):
		%camera.rotation.y -= 2 * delta
	if Input.is_action_pressed("cameraRot-"):
		%camera.rotation.y += 2 * delta

	if Input.is_action_pressed("cameraRotB"):
		%camera.rotation.x += 2 * delta
	if Input.is_action_pressed("cameraRotC"):
		%camera.rotation.x -= 2 * delta

	%camera.rotation.x = clamp(%camera.rotation.x, MIN_X, MAX_X)

	var offset_rotated = offsetCamera
	offset_rotated = offset_rotated.rotated(Vector3.RIGHT, %camera.rotation.x)
	offset_rotated = offset_rotated.rotated(Vector3.UP, %camera.rotation.y)
	%camera.global_position = global_position + offset_rotated

#func handleAnimation():
	#var anim = "idle"
	#
	#if velocity.y != 0:
		#anim = "wheelchair-sit"
	#elif velocity.x != 0 or velocity.z != 0:
		#anim = "walk"
#
	#$"char/AnimationPlayer".play(anim)
