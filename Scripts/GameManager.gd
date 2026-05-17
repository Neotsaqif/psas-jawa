extends Node

var player_gold: int = 150 # Start with more gold to buy miners
var enemy_gold: int = 150

var current_command: String = "attack" # attack, defend, garrison


var unit_scene: PackedScene = preload("res://Scenes/Unit.tscn")
var miner_scene: PackedScene = preload("res://Scenes/Miner.tscn")
var archer_scene: PackedScene = preload("res://Scenes/Archer.tscn")
var giant_scene: PackedScene = preload("res://Scenes/Giant.tscn")

signal player_gold_changed(new_gold)

func _ready():
	add_to_group("spawner")
	# Emit initial gold
	call_deferred("emit_initial_gold")

func emit_initial_gold():
	player_gold_changed.emit(player_gold)

func add_player_gold(amount: int) -> void:
	player_gold += amount
	player_gold_changed.emit(player_gold)

func add_enemy_gold(amount: int) -> void:
	enemy_gold += amount

func spend_player_gold(amount: int) -> bool:
	if player_gold >= amount:
		player_gold -= amount
		player_gold_changed.emit(player_gold)
		return true
	return false

func spawn_player_miner() -> void:
	var unit = miner_scene.instantiate()
	unit.team = "player"
	unit.global_position = get_node("/root/Main/PlayerBase").global_position + Vector2(60, 80)
	unit.get_node("ColorRect").color = Color(0.9, 0.9, 0.2)
	get_node("/root/Main").add_child(unit)

func spawn_enemy_miner() -> void:
	var unit = miner_scene.instantiate()
	unit.team = "enemy"
	unit.global_position = get_node("/root/Main/EnemyBase").global_position + Vector2(-60, 80)
	unit.get_node("ColorRect").color = Color(0.9, 0.9, 0.2)
	get_node("/root/Main").add_child(unit)

func spawn_player_unit() -> void:
	var unit = unit_scene.instantiate()
	unit.team = "player"
	unit.global_position = get_node("/root/Main/PlayerBase").global_position + Vector2(60, 80)
	unit.get_node("ColorRect").color = Color(0.2, 0.8, 0.2)
	get_node("/root/Main").add_child(unit)

func spawn_enemy_unit() -> void:
	var unit = unit_scene.instantiate()
	unit.team = "enemy"
	unit.global_position = get_node("/root/Main/EnemyBase").global_position + Vector2(-60, 80)
	unit.get_node("ColorRect").color = Color(0.8, 0.2, 0.2)
	get_node("/root/Main").add_child(unit)

func spawn_player_archer() -> void:
	if archer_scene:
		var unit = archer_scene.instantiate()
		unit.team = "player"
		unit.global_position = get_node("/root/Main/PlayerBase").global_position + Vector2(60, 80)
		unit.get_node("ColorRect").color = Color(0.2, 0.2, 0.8)
		get_node("/root/Main").add_child(unit)

func spawn_enemy_archer() -> void:
	if archer_scene:
		var unit = archer_scene.instantiate()
		unit.team = "enemy"
		unit.global_position = get_node("/root/Main/EnemyBase").global_position + Vector2(-60, 80)
		unit.get_node("ColorRect").color = Color(0.8, 0.2, 0.8)
		get_node("/root/Main").add_child(unit)

func spawn_player_giant() -> void:
	if giant_scene:
		var unit = giant_scene.instantiate()
		unit.team = "player"
		unit.global_position = get_node("/root/Main/PlayerBase").global_position + Vector2(60, 80)
		get_node("/root/Main").add_child(unit)

func spawn_enemy_giant() -> void:
	if giant_scene:
		var unit = giant_scene.instantiate()
		unit.team = "enemy"
		unit.global_position = get_node("/root/Main/EnemyBase").global_position + Vector2(-60, 80)
		get_node("/root/Main").add_child(unit)

func set_player_command(cmd: String) -> void:
	if cmd in ["attack", "defend", "garrison"]:
		current_command = cmd

