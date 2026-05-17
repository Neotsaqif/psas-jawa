extends Area2D

@export var team: String = "player"
@export var max_health: int = 1000
var current_health: int

func _ready() -> void:
	current_health = max_health
	add_to_group("base")
	add_to_group(team)

func take_damage(amount: int) -> void:
	current_health -= amount
	if current_health <= 0:
		die()

func die() -> void:
	print(team + " base destroyed!")
	# Signal game over logic here eventually
	queue_free()
