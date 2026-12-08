extends AnimatedSprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Engine.max_fps = 60;
	set_frame(0);
	show();


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_player_countdown() -> void:
	for i in range(0, 3):
		set_frame_and_progress(i, 0);
		await get_tree().create_timer(1.66666666667).timeout;
	hide();
