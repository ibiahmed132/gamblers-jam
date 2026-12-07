extends RigidBody2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	position = Vector2(0, -1000);


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	for i in range(0, 1000000000000000000):
		linear_velocity.x = 5000 * delta;
