extends CharacterBody2D
class_name Enemy

@export var speed = 200.0
@export var jump_force = -600.0
@export_enum("Tower", "Player") var target_mode = "Tower"

@export_category("Player Target Settings")

@export var turn_speed := 10;
@export var jump_threshold := 0.6
@export var fall_threshold := 0.6

@onready var player: CharacterBody2D = %Player
@onready var health: Health = %Health

const PLATFORM_MASK := 4
const PLAYER_MASK := 1
const ENEMY_MASK := 2

var impact: Vector2


func _ready() -> void:
	health.on_die.connect(_die)


func _physics_process(delta: float) -> void:
	
	if not is_on_floor():
		velocity += get_gravity() * delta

	match target_mode:
		"Tower":
			velocity.x = -speed
		"Player":
			_move_to_player()
	
	velocity += impact
	impact = lerp(impact, Vector2.ZERO, 50.0)

	if move_and_slide():
		for col in get_slide_collision_count():
			_handle_collision(get_slide_collision(col))


func _move_to_player():
	var direction := (player.position - position).normalized()
	
	if direction:
		velocity.x = move_toward(velocity.x, sign(direction.x) * speed, turn_speed)
		if direction.y < -jump_threshold and is_on_floor():
			velocity.y = jump_force
		if direction.y > fall_threshold:
			set_collision_mask_value(PLATFORM_MASK, false)
		else:
			set_collision_mask_value(PLATFORM_MASK, true)
	else:
		velocity.x = move_toward(velocity.x, 0, speed)


func _handle_collision(collision: KinematicCollision2D):
	if collision.get_collider() is Tower:
		var tower_attack = Attack.new(global_position, 10.0, 5.0, self)
		collision.get_collider().receive_attack(tower_attack)


func _die():
	queue_free()


func receive_attack(attack: Attack):
	health.damage(attack.damage)
	var knockback_direction := (position - attack.origin).normalized()
	impact = attack.knockback * knockback_direction
