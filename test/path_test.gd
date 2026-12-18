extends Node3D

@onready var enemy: Enemy = $Enemy
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	enemy.curve = $Path3D.curve
	enemy.died.connect(_on_enemy_died)
	enemy.reached_base.connect(_on_enemy_reached_base)
	
func _on_enemy_died(e: Enemy) -> void:
	print(e, " Enemy died signal received")
	
func _on_enemy_reached_base(e: Enemy) -> void:
	print(e, " Enemy reached end signal received")

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept") && is_instance_valid(enemy):
		enemy.take_damage(1.0)
		print(enemy, " enemy took damage, health now: ", enemy.health)
