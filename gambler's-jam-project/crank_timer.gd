extends Timer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	one_shot = false;
	wait_time = $"../../../../Point Counter".player_click_time;


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
