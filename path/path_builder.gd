extends Node3D

var path := ["straight", "left", "straight", "right", "straight", "straight"]
const TILES := {
	"straight" : preload("res://path/tiles/straight.tscn"),
	"left" : preload("res://path/tiles/turn_left.tscn"),
	"right" : preload("res://path/tiles/turn_right.tscn")
}

var curve : Curve3D = Curve3D.new()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var next_transform := global_transform
	curve.add_point(global_position)

	for tile_name in path:
		var scene : PackedScene = TILES[tile_name]
		var tile : Node3D = scene.instantiate()
		add_child(tile)
		tile.global_transform = next_transform
		next_transform = tile.get_node("Exit").global_transform
		
		var waypoints := tile.get_node("Waypoints").get_children()
		for waypoint : Node3D in waypoints:
			curve.add_point(waypoint.global_position)
		curve.add_point(tile.get_node("Exit").global_position)
		
