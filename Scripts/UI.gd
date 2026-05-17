extends CanvasLayer

@onready var gold_label = $Panel/VBoxContainer/GoldLabel
@onready var spawn_miner_btn = $Panel/VBoxContainer/SpawnMinerBtn
@onready var spawn_sword_btn = $Panel/VBoxContainer/SpawnSwordBtn
@onready var spawn_archer_btn = $Panel/VBoxContainer/SpawnArcherBtn
@onready var spawn_giant_btn = $Panel/VBoxContainer/SpawnGiantBtn

@onready var garrison_btn = $CommandPanel/HBoxContainer/GarrisonBtn
@onready var defend_btn = $CommandPanel/HBoxContainer/DefendBtn
@onready var attack_btn = $CommandPanel/HBoxContainer/AttackBtn

var game_manager: Node

func _ready() -> void:
	game_manager = get_node_or_null("/root/Main/GameManager")
	if game_manager:
		game_manager.player_gold_changed.connect(_on_gold_changed)
		_on_gold_changed(game_manager.player_gold)
	
	spawn_miner_btn.pressed.connect(func(): try_spawn("miner", 25))
	spawn_sword_btn.pressed.connect(func(): try_spawn("sword", 50))
	spawn_archer_btn.pressed.connect(func(): try_spawn("archer", 75))
	spawn_giant_btn.pressed.connect(func(): try_spawn("giant", 200))
	
	garrison_btn.pressed.connect(func(): if game_manager: game_manager.set_player_command("garrison"))
	defend_btn.pressed.connect(func(): if game_manager: game_manager.set_player_command("defend"))
	attack_btn.pressed.connect(func(): if game_manager: game_manager.set_player_command("attack"))

func _on_gold_changed(new_gold: int) -> void:
	if gold_label:
		gold_label.text = "Gold: " + str(new_gold)

func try_spawn(type: String, cost: int) -> void:
	if game_manager and game_manager.spend_player_gold(cost):
		if type == "miner":
			get_tree().call_group("spawner", "spawn_player_miner")
		elif type == "sword":
			get_tree().call_group("spawner", "spawn_player_unit")
		elif type == "archer":
			get_tree().call_group("spawner", "spawn_player_archer")
		elif type == "giant":
			get_tree().call_group("spawner", "spawn_player_giant")
