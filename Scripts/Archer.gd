extends CharacterBody2D

@export var team: String = "player"
@export var max_health: int = 60
@export var speed: float = 80.0
@export var attack_range: float = 300.0
@export var attack_cooldown: float = 1.5

var current_health: int
var target: Node2D = null
var attack_timer: float = 0.0
var base: Node2D = null
var arrow_scene: PackedScene = preload("res://Scenes/Arrow.tscn")

func _ready() -> void:
	current_health = max_health
	collision_mask = 0
	add_to_group("unit")
	add_to_group(team)
	find_base()

func find_base() -> void:
	var bases = get_tree().get_nodes_in_group("base")
	for b in bases:
		if b.team == team:
			base = b
			break

func _physics_process(delta: float) -> void:
	var command = "attack"
	var gm = get_node_or_null("/root/Main/GameManager")
	if gm and team == "player":
		command = gm.current_command

	if command == "garrison":
		if is_instance_valid(base):
			var dist = abs(global_position.x - base.global_position.x)
			if dist > 30:
				var dir = 1 if base.global_position.x > global_position.x else -1
				velocity = Vector2(dir * speed, 0)
				move_and_slide()
			else:
				velocity = Vector2.ZERO
		return

	var override_move_target = null
	if command == "defend" and is_instance_valid(base):
		var defend_x = base.global_position.x + (150 if team == "player" else -150)
		if abs(global_position.x - defend_x) > 100:
			override_move_target = Vector2(defend_x, global_position.y)

	if not is_instance_valid(target) or not target.has_method("take_damage"):
		find_target()
	
	if target:
		var distance = global_position.distance_to(target.global_position)
		if distance > attack_range:
			if override_move_target:
				var dir = 1 if override_move_target.x > global_position.x else -1
				velocity = Vector2(dir * speed, 0)
			else:
				var dir = 1 if target.global_position.x > global_position.x else -1
				velocity = Vector2(dir * speed, 0)
			move_and_slide()
		else:
			velocity = Vector2.ZERO
			attack_timer -= delta
			if attack_timer <= 0:
				shoot_arrow()
				attack_timer = attack_cooldown
	else:
		if override_move_target:
			var dir = 1 if override_move_target.x > global_position.x else -1
			velocity = Vector2(dir * speed, 0)
		else:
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
			if dist < closest_dist:
				closest_dist = dist
				target = enemy

func take_damage(amount: int) -> void:
	current_health -= amount
	if current_health <= 0:
		queue_free()

func shoot_arrow() -> void:
	var arrow = arrow_scene.instantiate()
	arrow.team = team
	arrow.global_position = global_position
	get_node("/root/Main").add_child(arrow)
