extends Node2D
@export_range(0,3,0.1) var rotation_speed:float
@export_range(0,20,0.1,"radians_as_degrees") var rotation_range:float
@export_range(0.5,1,0.1) var scale_range:float
@export_range(0,1,0.1) var scale_speed:float
var clockwise:bool = true
var scale_positive:bool=true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	rotate_message(rotation_speed,delta,rotation_range)
	scale_message(scale_speed,delta)

func rotate_message(speed:float, delta:float,max_angle:float):
	if clockwise:
		self.rotate(speed*delta)
	else: self.rotate(-speed*delta)
	
	if self.rotation >=max_angle:
		self.rotation=max_angle
		clockwise=false
	if self.rotation<=-max_angle:
		self.rotation=-max_angle
		clockwise=true

func scale_message(speed:float,delta:float):
	if scale_positive:
		self.scale+=Vector2(speed*delta,speed*delta)
	else: self.scale+=Vector2(-speed*delta,-speed*delta)
	
	if self.scale.x >= 1 || self.scale.y >= 1:
		self.scale=Vector2(1,1)
		scale_positive=false
	if self.scale.x < scale_range || self.scale.y < scale_range:
		self.scale=Vector2(scale_range,scale_range)
		scale_positive=true
		
		
		
		
