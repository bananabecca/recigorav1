extends CharacterBody3D 

const SPEED = 3
const JUMP_FORCE = 5

var RotationDirection

func _physics_process(delta: float) -> void:
	if !is_on_floor():
		velocity += get_gravity() * delta
		
	if is_on_floor() and Input.is_action_just_pressed("ui_accept"):
		velocity.y = JUMP_FORCE
	var direction = Input.get_vector("ui_left","ui_right","ui_up","ui_down")
	velocity = Vector3(direction.x,velocity.y,direction.y)
	
	if Vector2(velocity.z, velocity.x).length() > 0:
		RotationDirection = Vector2(velocity.z, velocity.x).angle()
		rotation.y = lerp_angle(rotation.y, RotationDirection, delta * 2)
	move_and_slide()
