extends Camera2D

var velo;
var size;
var speed = 0.75
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	size = get_viewport_rect().size
func movecamera(delta: float) -> void:
	if Input.is_action_pressed("Move Camera") == true:
			velo = Input.get_last_mouse_screen_velocity() *-1
	else:
		velo = Vector2(0,0)
	print(velo*-1)
	if velo > Vector2(125,125) or velo < Vector2(-125,-125): #Buffer to stop camera from being too responsive
		position += velo *delta * speed	
func zoomies(delta: float) -> void:
	if Input.is_action_just_released("Zoom In") == true:
		set_zoom(get_zoom() + Vector2(1,1))
	if Input.is_action_just_released("Zoom Out") == true:
		set_zoom(get_zoom() - Vector2(1,1))		
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	movecamera(delta)
	zoomies(delta)
