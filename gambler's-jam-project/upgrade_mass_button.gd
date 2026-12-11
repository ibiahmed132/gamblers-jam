extends Area2D

var clickable = false
var cost

signal mass_upgraded

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().create_timer(0.05).timeout;
	position = $"../Level1/Player".position;
	show();


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	cost = ($"../Point Counter".mass_upgrade_level + 1) * 120;
	if visible and clickable:
		if Input.is_action_just_pressed("left_click"):
			if $"../Point Counter".total_points >= cost:
				if ($"../Point Counter".mass_upgrade_level + 1) <= 5:
					$"../Point Counter".total_points -= cost;
					mass_upgraded.emit();
				else:
					print("Max level reached")
			else:
				print("Not enough points");


func _on_mouse_entered() -> void:
	clickable = true;


func _on_mouse_exited() -> void:
	clickable = false;


func _on_player_send_points(points: Variant) -> void:
	position = $"../Level1/Player".position;
	show();


func _on_start_button_begin_run() -> void:
	hide();
