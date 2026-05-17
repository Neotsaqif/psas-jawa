extends Node

var game_manager: Node
var spawn_timer: float = 0.0
var spawn_interval: float = 5.0
var unit_cost: int = 50

func _ready() -> void:
	game_manager = get_node_or_null("/root/Main/GameManager")

func _process(delta: float) -> void:
	if not game_manager:
		return
	
	spawn_timer += delta
	if spawn_timer >= spawn_interval:
		if game_manager.enemy_gold >= unit_cost:
			game_manager.enemy_gold -= unit_cost
			get_tree().call_group("spawner", "spawn_enemy_unit")
			spawn_timer = 0.0
