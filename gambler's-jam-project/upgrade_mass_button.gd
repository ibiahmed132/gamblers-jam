extends Area2D

var clickable = false

signal mass_upgraded

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if clickable:
		if Input.is_action_just_pressed("left_click"):
			if $"../Point Counter".total_points >= 500:
				$"../Point Counter".total_points -= 500;
				mass_upgraded.emit();
			else:
				print("Not enough points");


func _on_mouse_entered() -> void:
	clickable = true;


func _on_mouse_exited() -> void:
	clickable = false;
