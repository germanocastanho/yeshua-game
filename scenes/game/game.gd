extends "res://addons/MetroidvaniaSystem/Template/Scripts/MetSysGame.gd"

@export_file("*.tscn") var first_room: String
@export var fade_time: float = 0.5
@export var burial_time: float = 3.0

@onready var _backdrop: ColorRect = $Backdrop
@onready var _darkness: CanvasModulate = $Darkness
@onready var _player: Player = $Player
@onready var _black: ColorRect = $Fade/Black


func _ready() -> void:
	MetSys.reset_state()
	MetSys.set_save_data()
	set_player(_player)
	room_loaded.connect(_on_room_loaded)
	World.changed.connect(_on_world_changed)
	load_room(first_room)
	add_module("RoomTransitions.gd")


func lift_darkness(duration: float) -> void:
	var tween: Tween = create_tween().set_parallel()
	tween.tween_property(_darkness, "color", Color.WHITE, duration)
	tween.tween_property(_player.light, "energy", 0.0, duration)


func _on_room_loaded() -> void:
	var camera: Camera2D = _player.camera
	var room: MetroidvaniaSystem.RoomInstance = MetSys.get_current_room_instance()
	room.adjust_camera_limits(camera)
	var view_height: int = roundi(get_viewport().get_visible_rect().size.y)
	camera.limit_bottom = maxi(camera.limit_bottom, view_height)
	_backdrop.size = Vector2(camera.limit_right, camera.limit_bottom)
	_darkness.visible = World.state == World.State.AFTER
	_player.light.enabled = _darkness.visible
	_hide_player_until_arrival()


## A teleported kinematic body takes two physics steps to arrive. Until then, the
## areas of a new room would see the player where they left the previous one.
func _hide_player_until_arrival() -> void:
	_player.set_collision_layer_value(1, false)
	for step: int in 2:
		await get_tree().physics_frame
	_player.set_collision_layer_value(1, true)


func _on_world_changed() -> void:
	_player.set_physics_process(false)
	await _fade_to(1.0)
	await load_room(map.scene_file_path)
	await get_tree().create_timer(burial_time).timeout
	await _fade_to(0.0)
	_player.velocity = Vector2.ZERO
	_player.set_physics_process(true)


func _fade_to(alpha: float) -> void:
	var tween: Tween = create_tween()
	tween.tween_property(_black, "modulate:a", alpha, fade_time)
	await tween.finished
