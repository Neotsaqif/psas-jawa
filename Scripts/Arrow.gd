extends Area2D

@export var damage: int = 15
@export var speed: float = 300.0
@export var team: String = "player"

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	area_entered.connect(_on_area_entered)

func _physics_process(delta: float) -> void:
	var dir = 1 if team == "player" else -1
	position.x += dir * speed * delta

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("unit") and body.get("team") != team:
		if body.has_method("take_damage"):
			body.take_damage(damage)
			queue_free()

func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("base") and area.get("team") != team:
		if area.has_method("take_damage"):
			area.take_damage(damage)
			queue_free()
