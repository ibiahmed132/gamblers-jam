extends RigidBody2D

var base_speed = 100
var is_mouse_here = false
var its_clicking_time = true
var clicks = 0
var power
var begin = true
var motion = false
var points_this_run
var countdown_timer = 3

signal countdown
signal send_points(points)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	mass = $"../../Point Counter".player_mass;
	Engine.max_fps = 60;
	position = Vector2(0, 20);
	points_this_run = 0;
	
	
func _on_begin_run() -> void:
	mass = $"../../Point Counter".player_mass;
	power = $"../../Point Counter".player_power;
	position = Vector2(0, 20);
	points_this_run = 0;
	motion = false;
	clicks = 0;
	its_clicking_time = false;
	begin = false;
	countdown.emit();
	await get_tree().create_timer(countdown_timer).timeout;
	$PlayerCrank/CrankTimer.start();
	its_clicking_time = true;
	begin = true;


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if its_clicking_time:
		if is_mouse_here and Input.is_action_just_pressed("left_click"):
			clicks += 1;
			$CrankSound.play();
	
	if !its_clicking_time and begin:
		if clicks != 0:
			apply_central_impulse(Vector2(power * clicks * base_speed, 0));
		else:
			send_points.emit(0);
		begin = false;
	
	if abs(linear_velocity.x) > 0.1:
		motion = true;
	else:
		if !begin and motion:
			points_this_run = int(round(position.x))/10;
			print("Points: ", points_this_run);
			send_points.emit(points_this_run);
			motion = false;


func _on_crank_click_area_mouse_entered() -> void:
	is_mouse_here = true;


func _on_crank_click_area_mouse_exited() -> void:
	is_mouse_here = false;


func _on_crank_timer_timeout() -> void:
	its_clicking_time = false;
