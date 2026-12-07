extends Camera2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Engine.max_fps = 60;


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var maxdiff = 20;
	var smoothing = 5;
	var diffx = $"../Player".position.x - position.x;
	if diffx >= maxdiff:
		diffx = maxdiff;
	elif diffx <= -maxdiff:
		diffx = -maxdiff;
	if $"../Player".linear_velocity.x != 0:
		position.x = $"../Player".position.x - diffx;
	else:
		while $"../Player".position.x - position.x != 0:
			position.x = $"../Player".position.x + diffx;
	
	var diffy = $"../Player".position.y - position.y;
	if diffy >= maxdiff:
		diffy = maxdiff;
	elif diffy <= -maxdiff:
		diffy = -maxdiff;
	if $"../Player".linear_velocity.y != 0:
		position.y = $"../Player".position.y - diffy;
	else:
		while $"../Player".position.y - position.y != 0:
			position.y = $"../Player".position.y + diffy;
