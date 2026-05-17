extends CanvasLayer

@onready var gold_label = $Panel/VBoxContainer/GoldLabel
@onready var spawn_button = $Panel/VBoxContainer/SpawnButton

var game_manager: Node

func _ready() -> void:
	# Main must exist, and GameManager is a child
	game_manager = get_node_or_null("/root/Main/GameManager")
	if game_manager:
		game_manager.player_gold_changed.connect(_on_gold_changed)
		_on_gold_changed(game_manager.player_gold)
	
	spawn_button.pressed.connect(_on_spawn_pressed)

func _on_gold_changed(new_gold: int) -> void:
	if gold_label:
		gold_label.text = "Gold: " + str(new_gold)

func _on_spawn_pressed() -> void:
	var unit_cost = 50
	if game_manager and game_manager.spend_player_gold(unit_cost):
		get_tree().call_group("spawner", "spawn_player_unit")
