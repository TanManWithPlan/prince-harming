extends CharacterBody2D
class_name Player

@export var speed = 200.0
@export var jump_force = -400.0


func _physics_process(delta: float) -> void:
	
	if not is_on_floor():
		var gravity := get_gravity()
		if Input.is_action_pressed("move_down"):
			gravity *= 8
		velocity += gravity * delta

	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_force
	if Input.is_action_just_released("jump") and velocity.y < 0:
		velocity.y = move_toward(velocity.y, 0, 250)

	var direction := Input.get_axis("move_left", "move_right")
	if direction:
		velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)

	move_and_slide()
