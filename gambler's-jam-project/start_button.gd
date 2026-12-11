extends Area2D

var clickable = false

signal begin_run

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().create_timer(0.05).timeout;
	position = $"../Level1/Player".position;
	show();


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if visible and clickable:
		if Input.is_action_just_pressed("left_click"):
			begin_run.emit();
			hide();


func _on_mouse_entered() -> void:
	clickable = true;


func _on_mouse_exited() -> void:
	clickable = false;


func _on_player_send_points(points: Variant) -> void:
	position = $"../Level1/Player".position;
	show();
