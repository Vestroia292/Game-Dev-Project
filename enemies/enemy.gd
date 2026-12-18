extends Node3D

@export var speed := 3.0
var curve: Curve3D
var distance := 0.0

func _physics_process(delta: float) -> void:
	if curve == null:
		return
	distance += delta * speed
	global_position = curve.sample_baked(distance, true) 
	#do i need to use path.to_global here for global_position?
	
	if distance >= curve.get_baked_length():
		#JASU: -1 to player base's HP here?
		print("Reached end")
		set_physics_process(false)		
