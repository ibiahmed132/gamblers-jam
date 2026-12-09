extends Node2D

var speed_per_click
var total_points
var player_mass


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	total_points = 0;
	speed_per_click = 100;
	player_mass = 1;
	Engine.max_fps = 60;


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_player_send_points(points: Variant) -> void:
	total_points += points;
	print(total_points);
