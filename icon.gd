extends Sprite2D

@export var speed = 500
var screen_size
func _ready() -> void:
	screen_size = get_viewport_rect().size
	pass
	

# called every frame
func _process(delta: float) -> void:
	if Input.is_action_pressed("ui_right"):
		position.x += 1
	if Input.is_action_pressed("ui_left"):
		position.x -= 1
	if Input.is_action_pressed("ui_up"):
		position.y -= 1
	if Input.is_action_pressed("ui_down"):
		position.y += 1
	
	# check to see if node is out of bounds
	if position.x > screen_size.x or position.y > screen_size.y:
		print("Node is out of bounds")
	pass
