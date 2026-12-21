class_name Base

extends Node3D

@export var max_health := 25.0
var health : float

var is_alive := true

signal destroyed

func take_damage(amount: float) -> void:
	if !is_alive:
		return
	health -= amount
	if health <= 0:
		is_alive = false
		destroyed.emit()
		

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	health = max_health
