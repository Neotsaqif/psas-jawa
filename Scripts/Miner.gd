extends CharacterBody2D

@export var team: String = "player"
@export var speed: float = 80.0
@export var mining_time: float = 2.0
@export var gold_capacity: int = 15
@export var current_health: int = 50

var target: Node2D = null
var base: Node2D = null
var is_mining: bool = false
var has_gold: bool = false
var mining_timer: float = 0.0

func _ready() -> void:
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

	if not is_instance_valid(target) and not has_gold:
		find_gold_mine()
	
	if has_gold:
		if is_instance_valid(base):
			var dist = abs(global_position.x - base.global_position.x)
			if dist > 30:
				var dir = 1 if base.global_position.x > global_position.x else -1
				velocity = Vector2(dir * speed, 0)
				move_and_slide()
			else:
				deposit_gold()
	elif target:
		var dist = abs(global_position.x - target.global_position.x)
		if dist > 30:
			var dir = 1 if target.global_position.x > global_position.x else -1
			velocity = Vector2(dir * speed, 0)
			move_and_slide()
		else:
			is_mining = true
			velocity = Vector2.ZERO
			mining_timer += delta
			if mining_timer >= mining_time:
				mining_timer = 0.0
				is_mining = false
				has_gold = true

func find_gold_mine() -> void:
	var mines = get_tree().get_nodes_in_group("gold_mine")
	var closest_dist = INF
	target = null
	for m in mines:
		var dist = global_position.distance_to(m.global_position)
		if dist < closest_dist:
			closest_dist = dist
			target = m

func deposit_gold() -> void:
	has_gold = false
	var gm = get_node_or_null("/root/Main/GameManager")
	if gm:
		if team == "player":
			gm.add_player_gold(gold_capacity)
		else:
			gm.add_enemy_gold(gold_capacity)

func take_damage(amount: int) -> void:
	current_health -= amount
	if current_health <= 0:
		queue_free()
