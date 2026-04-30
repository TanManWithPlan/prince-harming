extends RefCounted
class_name Attack

var attacker: Node2D
var origin: Vector2
var knockback: float = 10.0
var damage: float = 10.0

func _init(origin: Vector2, damage: float, knockback: float = 0.0, attacker: Node2D = null) -> void:
	self.origin = origin
	self.knockback = knockback
	self.damage = damage
	self.attacker = attacker
