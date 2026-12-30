class_name RoomState
extends Node2D

@export var state: World.State = World.State.BEFORE


func _ready() -> void:
	if World.state != state:
		queue_free()
