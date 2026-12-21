extends Node3D

@export var enemy_scene: PackedScene
@export var spawn_count:= 5
@export var spawn_interval:= 1.0
@export var path: Path3D

var enemies_spawned:= 0

signal enemy_spawned(enemy: Enemy)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Timer.timeout.connect(_on_timer_timeout)
	$Timer.wait_time = spawn_interval
	$Timer.start()
		
	
func _on_timer_timeout() -> void:
	if enemies_spawned < spawn_count:
		var enemy: Enemy = enemy_scene.instantiate()
		enemy.curve = path.curve
		add_child(enemy)
		enemies_spawned+= 1
		enemy_spawned.emit(enemy)
	else:
		$Timer.stop()
