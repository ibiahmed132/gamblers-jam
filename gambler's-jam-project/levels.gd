extends Node2D

var speed_per_click
var total_points
var player_mass = 2
var player_power = 1
var player_click_time = 3
var mass_upgrade_level
var power_upgrade_level
var time_upgrade_level

signal purchase;

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	mass_upgrade_level = 0;
	power_upgrade_level = 0;
	time_upgrade_level = 0;
	player_mass = 2;
	player_power = 1;
	player_click_time = 3;
	total_points = 100000;
	speed_per_click = 100;
	Engine.max_fps = 60;
	show();


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position = $"../Level1/Player".position;


func _on_player_send_points(points: Variant) -> void:
	total_points += points;
	print(total_points);
	show();


func _on_upgrade_mass_button_mass_upgraded() -> void:
	if mass_upgrade_level <= 4:
		player_mass = 0.75 * player_mass;
		mass_upgrade_level += 1;
		purchase.emit();


func _on_upgrade_power_button_power_upgraded() -> void:
	if power_upgrade_level <= 5:
		player_power = 1.05 * player_power;
		power_upgrade_level += 1;
		purchase.emit();


func _on_upgrade_time_button_time_upgraded() -> void:
	if time_upgrade_level <= 5:
		player_click_time = 0.5 + player_click_time;
		time_upgrade_level += 1;
		purchase.emit();


func _on_start_button_begin_run() -> void:
	hide();
