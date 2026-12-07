extends Camera2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Engine.max_fps = 60;


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var diffx = $"../Player".position.x - position.x;
	if diffx >= 20:
		diffx = 20;
	elif diffx <= -20:
		diffx = -20;
	if $"../Player".linear_velocity.x > 0:
		position.x = $"../Player".position.x - diffx;
	else:
		position.x = $"../Player".position.x;
	
	var diffy = $"../Player".position.y - position.y;
	if diffy >= 20:
		diffy = 20;
	elif diffy <= -20:
		diffy = -20;
		#poop haha
	if $"../Player".linear_velocity.y > 0:
		position.y = $"../Player".position.y - diffy;
	else:
		position.y = $"../Player".position.y;
