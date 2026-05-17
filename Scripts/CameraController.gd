extends Camera2D

@export var pan_speed: float = 600.0
@export var min_x: float = 576.0
@export var max_x: float = 1000.0 

func _process(delta: float) -> void:
	var move_dir = 0.0
	
	if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT):
		move_dir -= 1.0
	if Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT):
		move_dir += 1.0
		
	var mouse_pos = get_viewport().get_mouse_position()
	var viewport_size = get_viewport_rect().size
	var edge_margin = 20.0
	
	if mouse_pos.x < edge_margin:
		move_dir -= 1.0
	elif mouse_pos.x > viewport_size.x - edge_margin:
		move_dir += 1.0
		
	position.x += move_dir * pan_speed * delta
	position.x = clamp(position.x, min_x, max_x)
