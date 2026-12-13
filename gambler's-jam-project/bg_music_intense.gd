extends AudioStreamPlayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	volume_db = -80;


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_player_send_points(points: Variant) -> void:
	volume_db = -80;


func _on_start_button_begin_run() -> void:
	volume_db = 0;
