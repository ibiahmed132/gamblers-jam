extends Label


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if $"../../Point Counter".mass_upgrade_level != 5:
		text = ("Price: %d" % $"..".cost);
	else:
		text = "Max";
