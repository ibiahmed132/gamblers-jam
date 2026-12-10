extends AnimatedSprite2D

var digits = []
var clones: Array[Node] = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide();


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_player_send_points(points: Variant) -> void:
	display_digits();


func _on_point_counter_purchase() -> void:
	display_digits();


func display_digits():
	await get_tree().create_timer(0.01).timeout;
	digits = [];
	for c in clones:
		c.queue_free();
	clones = [];
	var number = $"..".total_points;
	var digit;
	if number == 0:
		digits.append(0);
	else:
		while number != 0:
			digit = number % 10;
			digits.push_front(digit);
			number = (number - digit)/10;
	
	position = Vector2(-190, -110);
	var distance = 25 * len(digits);
	
	for d in digits:
		set_frame(d);
		var clone = $".".duplicate();
		clones.append(clone);
		get_parent().add_child(clone);
		clone.show();
		position += Vector2(25, 0)
