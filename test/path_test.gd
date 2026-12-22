extends Node3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Spawner.enemy_spawned.connect(_on_enemy_spawned)
	$Spawner.curve = $PathBuilder.curve
	$Base.global_position = $PathBuilder.curve.sample_baked($PathBuilder.curve.get_baked_length())
	$Base.destroyed.connect(_on_base_destroyed)
	
	
func _on_enemy_spawned(e: Enemy) -> void:
	print(e, " spawned")
	e.died.connect(_on_enemy_died)
	e.reached_base.connect(_on_enemy_reached_base)
	
func _on_enemy_died(e: Enemy) -> void:
	print(e, " Enemy died signal received")
	
func _on_enemy_reached_base(e: Enemy) -> void:
	$Base.take_damage(e.base_damage)
	print("base took ", e.base_damage, " dmg. Base HP: ", $Base.health)
	
func _on_base_destroyed() -> void:
	print("Base destroyed")

#space to dmg enemy, will be replaced with kevin's tower later
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		var target: Enemy = get_tree().get_first_node_in_group("enemies")
		if target != null:
			target.take_damage(1.0)
			print(target, " enemy took damage, health now: ", target.health)
