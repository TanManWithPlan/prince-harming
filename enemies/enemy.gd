extends CharacterBody2D
class_name Enemy

@export var speed = 200.0
@export var jump_force = -400.0

@onready var player: CharacterBody2D = %Player

func _physics_process(delta: float) -> void:
	
	if not is_on_floor():
		velocity += get_gravity() * delta

	var direction := (player.position - position).normalized()

	if direction.y < 100.0 and is_on_floor():
		velocity.y = jump_force

	if direction:
		velocity.x = move_toward(velocity.x, sign(direction.x) * speed, speed)
	else:
		velocity.x = move_toward(velocity.x, 0, speed)

	move_and_slide()
