extends CharacterBody2D
class_name Player

@export var speed := 200.0
@export var jump_force := -1000.0

# Used for changing the speed without losing the original value
var calculated_speed := speed

# Collision Masks
const PLATFORM_MASK := 4
const PLAYER_MASK := 1
const ENEMY_MASK := 2

@onready var health: Health = $Health


func _ready() -> void:
	health.on_die.connect(_die)


func _physics_process(delta: float) -> void:
	
	if not is_on_floor():
		var gravity := get_gravity()
		velocity += gravity * delta
		if Input.is_action_pressed("move_down"):
			velocity.y = max(500.0, velocity.y)
	
	if Input.is_action_just_pressed("move_down"):
		set_collision_mask_value(PLATFORM_MASK, false)
	if Input.is_action_just_released("move_down"):
		set_collision_mask_value(PLATFORM_MASK, true)

	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_force
	if Input.is_action_just_released("jump") and velocity.y < 0:
		velocity.y = move_toward(velocity.y, 0, 1000.0)	

	var direction := Input.get_axis("move_left", "move_right")
	if direction:
		if Input.is_action_just_pressed("dash"):
			calculated_speed = speed * 8
	velocity.x = direction * calculated_speed
	
	# Slowly return speed to regular speed (from dashing speed)
	calculated_speed = move_toward(calculated_speed, speed, 250.0)
	
	# Removes collision while dashing
	if is_equal_approx(calculated_speed, speed):
		# Not dashing
		set_collision_layer_value(PLAYER_MASK, true)
		set_collision_mask_value(ENEMY_MASK, true)
	else:
		# Dashing
		set_collision_layer_value(PLAYER_MASK, false)
		set_collision_mask_value(ENEMY_MASK, false)
	
	move_and_slide()


func _die():
	queue_free()


func receive_attack(attack: Attack):
	health.damage(attack.damage)
