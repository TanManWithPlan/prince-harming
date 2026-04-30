extends Node
class_name Health

signal on_die

@export var max_health := 50.0
@onready var health := max_health:
	set(value):
		health = clampf(value, 0.0, max_health)
		if is_equal_approx(health, 0.0):
			on_die.emit()


func damage(amount: float):
	health -= amount


func heal(amount: float):
	health += amount


func set_health(amount:float):
	health = amount
