extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

const STOP = preload("res://Prefabs/icon.tscn")
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("Place") == true:
		var stop = STOP.instantiate()
		stop.position = get_global_mouse_position()
