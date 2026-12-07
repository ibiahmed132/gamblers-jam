extends RigidBody2D

var is_mouse_here = false
var its_clicking_time = true
var clicks = 0
var begin = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Engine.max_fps = 60;
	position = Vector2(0, 50);
	$PlayerCrank/CrankTimer.start();
	its_clicking_time = true;


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if its_clicking_time:
		if is_mouse_here and Input.is_action_just_pressed("left_click"):
			clicks += 1;
	
	if !its_clicking_time and begin:
		linear_velocity.x = clicks * 100;
		begin = false;


func _on_crank_click_area_mouse_entered() -> void:
	is_mouse_here = true;


func _on_crank_click_area_mouse_exited() -> void:
	is_mouse_here = false;


func _on_crank_timer_timeout() -> void:
	its_clicking_time = false;
