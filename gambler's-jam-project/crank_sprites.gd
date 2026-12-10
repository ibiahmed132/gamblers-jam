extends AnimatedSprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_start_button_begin_run() -> void:
	await get_tree().create_timer($"../..".countdown_timer).timeout;
	play("default");


func _on_crank_timer_timeout() -> void:
	play_backwards("default");
	
	


func _on_player_send_points(points: Variant) -> void:
	stop();
