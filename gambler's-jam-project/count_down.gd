extends AnimatedSprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Engine.max_fps = 60;
	set_frame(0);
	hide();


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_player_countdown() -> void:
	
	for i in range(0, 3):
		set_frame_and_progress(i, 0);
		await get_tree().create_timer($"..".countdown_timer/3.0).timeout;
	hide();


func _on_start_button_begin_run() -> void:
	show();
