extends Node2D

var levels = 0
var points = 0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Engine.max_fps = 60;


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func _on_player_send_points(points: Variant) -> void:
	points += $".".points_this_run;
