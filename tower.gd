extends StaticBody2D
class_name Tower

@onready var health: Health = %Health


func _ready() -> void:
	health.on_die.connect(_die)


func _die():
	queue_free.call_deferred()


func receive_attack(attack: Attack):
	print("Tower received ", attack.damage, " damage")
	health.damage(attack.damage)
	# Add an animation in the future in the place where the attack happened + shake
	if attack.attacker and attack.attacker is Enemy:
		var origin := Vector2(position.x, attack.attacker.position.y)
		attack.attacker.receive_attack(Attack.new(origin, 1.0, 50.0))
