extends Node2D
var dragging = false
var click_radius = 32 # Size of the sprite.

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func rotate_around_mouse(event):
	event=InputEventMouseMotion
	$Sprite2D.rotation=	$Sprite2D.position.angle_to()
	event.position.angle_to($Sprite2D.position)

func _input(event):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if (event.position - $Sprite2D.position).length() < click_radius:
			# Start dragging if the click is on the sprite.
			if not dragging and event.pressed:
				dragging = true
		# Stop dragging if the button is released.
		if dragging and not event.pressed:
			dragging = false

	if event is InputEventMouseMotion and dragging:
		# While dragging, move the sprite with the mouse.
		$Sprite2D.position = event.position
	if event is InputEventMouseMotion:
		$Sprite2D.rotation=$Sprite2D.position.angle_to_point(event.position)+PI/2
		$MeshInstance2D.rotation=$MeshInstance2D.position.angle_to_point(event.position)+PI/2
		# PI/2 added because texture is looking up instead of to the right (trigonometry)
