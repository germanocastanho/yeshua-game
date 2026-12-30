extends "res://addons/MetroidvaniaSystem/Template/Scripts/MetSysGame.gd"

@export_file("*.tscn") var first_room: String

@onready var _player: Player = $Player


func _ready() -> void:
	World.state = World.State.BEFORE
	MetSys.reset_state()
	MetSys.set_save_data()
	set_player(_player)
	room_loaded.connect(_on_room_loaded)
	load_room(first_room)
	add_module("RoomTransitions.gd")


func _on_room_loaded() -> void:
	var camera: Camera2D = _player.camera
	MetSys.get_current_room_instance().adjust_camera_limits(camera)
	var view_height: int = roundi(get_viewport().get_visible_rect().size.y)
	camera.limit_bottom = maxi(camera.limit_bottom, view_height)
