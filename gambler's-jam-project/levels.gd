extends Node2D

var speed_per_click
var total_points
var player_mass = 2
var upgrade_level


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	upgrade_level = 0;
	player_mass = 2;
	total_points = 0;
	speed_per_click = 100;
	Engine.max_fps = 60;


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_player_send_points(points: Variant) -> void:
	total_points += points;
	print(total_points);


func _on_upgrade_mass_button_mass_upgraded() -> void:
	if upgrade_level <= 4:
		player_mass = 0.75 * player_mass;
		upgrade_level += 1;
