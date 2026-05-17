extends Node

var game_manager: Node
var spawn_timer: float = 0.0
var spawn_interval: float = 3.0

func _ready() -> void:
	game_manager = get_node_or_null("/root/Main/GameManager")

func _process(delta: float) -> void:
	if not game_manager:
		return
	
	spawn_timer += delta
	if spawn_timer >= spawn_interval:
		spawn_timer = 0.0
		
		var gold = game_manager.enemy_gold
		var choice = randi() % 100
		
		# Count current enemy miners loosely
		var miners = 0
		for enemy in get_tree().get_nodes_in_group("enemy"):
			# Just checking if they have the 'mining_time' property as a hack to see if they are a miner
			if "mining_time" in enemy:
				miners += 1
				
		if miners < 3 and gold >= 25:
			game_manager.enemy_gold -= 25
			get_tree().call_group("spawner", "spawn_enemy_miner")
		elif gold >= 200 and choice > 90:
			game_manager.enemy_gold -= 200
			get_tree().call_group("spawner", "spawn_enemy_giant")
		elif gold >= 75 and choice > 50:
			game_manager.enemy_gold -= 75
			get_tree().call_group("spawner", "spawn_enemy_archer")
		elif gold >= 50:
			game_manager.enemy_gold -= 50
			get_tree().call_group("spawner", "spawn_enemy_unit")
