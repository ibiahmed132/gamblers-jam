extends Camera2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Engine.max_fps = 60;

#func _process(delta: float) -> void:
	#position = $"../Player".position;

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	#var maxdiff = 20;
	#var smoothing = 20;
	#var diffx = $"../Player".position.x - position.x;
	#if diffx >= maxdiff:
		#diffx = maxdiff;
	#elif diffx <= -maxdiff:
		#diffx = -maxdiff;
	#if round($"../Player".linear_velocity.x) != 0:
		#position.x = $"../Player".position.x - diffx;
	#else:
		#position.x = $"../Player".position.x - diffx/smoothing;
	#
	#var diffy = $"../Player".position.y - position.y;
	#if diffy >= maxdiff:
		#diffy = maxdiff;
	#if round($"../Player".linear_velocity.y) != 0:
		#position.y = $"../Player".position.y - diffy;
	#else:
		#position.y = $"../Player".position.y - diffy/smoothing;
