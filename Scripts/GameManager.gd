extends Node

var player_gold: int = 100
var enemy_gold: int = 100
var gold_tick_timer: float = 0.0
var gold_tick_interval: float = 1.0
var gold_per_tick: int = 10

var unit_scene: PackedScene = preload("res://Scenes/Unit.tscn")

signal player_gold_changed(new_gold)

func _ready():
	add_to_group("spawner")

func _process(delta: float) -> void:
	gold_tick_timer += delta
	if gold_tick_timer >= gold_tick_interval:
		gold_tick_timer -= gold_tick_interval
		player_gold += gold_per_tick
		enemy_gold += gold_per_tick
		player_gold_changed.emit(player_gold)

func spend_player_gold(amount: int) -> bool:
	if player_gold >= amount:
		player_gold -= amount
		player_gold_changed.emit(player_gold)
		return true
	return false

func spawn_player_unit() -> void:
	var unit = unit_scene.instantiate()
	unit.team = "player"
	unit.global_position = get_node("/root/Main/PlayerBase").global_position + Vector2(60, 80)
	unit.get_node("ColorRect").color = Color(0.2, 0.8, 0.2) # Green for player
	get_node("/root/Main").add_child(unit)

func spawn_enemy_unit() -> void:
	var unit = unit_scene.instantiate()
	unit.team = "enemy"
	unit.global_position = get_node("/root/Main/EnemyBase").global_position + Vector2(-60, 80)
	unit.get_node("ColorRect").color = Color(0.8, 0.2, 0.2) # Red for enemy
	get_node("/root/Main").add_child(unit)
