extends CharacterBody2D

@export var team: String = "player"
@export var max_health: int = 100
@export var damage: int = 10
@export var speed: float = 100.0
@export var attack_range: float = 30.0
@export var attack_cooldown: float = 1.0

var current_health: int
var target: Node2D = null
var attack_timer: float = 0.0

func _ready() -> void:
	current_health = max_health
	add_to_group("unit")
	add_to_group(team)

func _physics_process(delta: float) -> void:
	if not is_instance_valid(target) or target.current_health <= 0:
		find_target()
	
	if target:
		var distance = global_position.distance_to(target.global_position)
		if distance > attack_range:
			# Move towards target horizontally
			var dir = 1 if target.global_position.x > global_position.x else -1
			velocity = Vector2(dir * speed, 0)
			move_and_slide()
		else:
			# Attack
			velocity = Vector2.ZERO
			attack_timer -= delta
			if attack_timer <= 0:
				attack_target()
				attack_timer = attack_cooldown
	else:
		# If no target, move forward based on team
		var dir = 1 if team == "player" else -1
		velocity = Vector2(dir * speed, 0)
		move_and_slide()

func find_target() -> void:
	target = null
	var enemy_team = "enemy" if team == "player" else "player"
	
	var enemies = get_tree().get_nodes_in_group(enemy_team)
	var closest_dist = INF
	
	for enemy in enemies:
		if is_instance_valid(enemy) and enemy.has_method("take_damage"):
			var dist = global_position.distance_to(enemy.global_position)
			# Stick war legacy only attacks enemies in front mostly, but simple closest works for 2D line
			if dist < closest_dist:
				closest_dist = dist
				target = enemy

func take_damage(amount: int) -> void:
	current_health -= amount
	if current_health <= 0:
		die()

func die() -> void:
	queue_free()

func attack_target() -> void:
	if is_instance_valid(target) and target.has_method("take_damage"):
		target.take_damage(damage)
