class_name Enemy
extends Node3D

#signals
signal died(enemy: Enemy)
signal reached_base(enemy: Enemy)

#movement
@export var speed := 3.0
var curve: Curve3D
var distance := 0.0

#hp
@export var max_health := 5.0
var health : float
var is_alive := true

#atk dmg
@export var base_damage := 10

func _ready() -> void:
	add_to_group("enemies")
	health = max_health
	if curve != null:
		global_transform = curve.sample_baked_with_rotation(0.0, true)

	
func take_damage(amount: float) -> void:
	if !is_alive:
		return
	health -= amount
	if(health <= 0):
		is_alive = false
		died.emit(self)
		queue_free()

func _physics_process(delta: float) -> void:
	if curve == null || !is_alive:
		return
	# JASU: if there's a case where an enemy stops and attacks a tower or something, then that should  be checked here
	distance += delta * speed
	global_transform = curve.sample_baked_with_rotation(distance, true)
	#JASU: chose with rotation to help with direction enemy is facing
	
	if distance >= curve.get_baked_length():
		is_alive = false
		reached_base.emit(self)
		queue_free()
		
