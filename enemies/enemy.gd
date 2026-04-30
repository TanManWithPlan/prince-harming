extends CharacterBody2D
class_name Enemy

@export var speed = 200.0
@export var jump_force = -600.0
@export_enum("Tower", "Player") var target_mode = "Tower"

@onready var player: CharacterBody2D = %Player


func _physics_process(delta: float) -> void:
	
	if not is_on_floor():
		velocity += get_gravity() * delta

	match target_mode:
		"Tower":
			velocity.x = -speed
		"Player":
			_move_to_player()

	if move_and_slide():
		for col in get_slide_collision_count():
			_handle_collision(get_slide_collision(col))


func _move_to_player():
	var direction := (player.position - position).normalized()
	
	if direction:
		velocity.x = move_toward(velocity.x, sign(direction.x) * speed, speed)
		if direction.y < -0.5 and is_on_floor():
			velocity.y = jump_force
	else:
		velocity.x = move_toward(velocity.x, 0, speed)


func _handle_collision(collision: KinematicCollision2D):
	pass
