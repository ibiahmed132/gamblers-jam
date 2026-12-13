extends Sprite2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide();


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_player_send_points(points: Variant) -> void:
	position = Vector2(-265, -110);
	show();


func _on_start_button_begin_run() -> void:
	hide();
