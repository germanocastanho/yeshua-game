class_name ShoutingSpirit
extends Node2D
## A spirit that shouts at the player through the person it occupies. It swells with
## each breath, shouts when it is full, and loses the breath when the voice strikes.

const SHOUT: PackedScene = preload("res://scenes/spirit/shout.tscn")

@export var breath_time: float = 2.0

var _player: Player
var _breathing: Tween

@onready var _host: Area2D = $Host
@onready var _sight: Area2D = $Sight
@onready var _mouth: Marker2D = $Mouth
@onready var _breath: ColorRect = %Breath
@onready var _empty: Vector2 = _breath.scale


func _ready() -> void:
	_host.area_entered.connect(_on_host_area_entered)
	_sight.body_entered.connect(_on_sight_body_entered)
	_sight.body_exited.connect(_on_sight_body_exited)


func _breathe() -> void:
	_lose_breath()
	_breathing = create_tween().set_loops()
	var swelling: PropertyTweener = _breathing.tween_property(
		_breath, "scale", Vector2.ONE, breath_time
	)
	swelling.from(_empty).set_trans(Tween.TRANS_QUART).set_ease(Tween.EASE_IN)
	_breathing.tween_callback(_shout)


func _lose_breath() -> void:
	if _breathing:
		_breathing.kill()
	_breath.scale = _empty


func _shout() -> void:
	var shout: Shout = SHOUT.instantiate()
	shout.position = _mouth.position
	if _player.global_position.x < global_position.x:
		shout.scale.x = -1.0
	add_child(shout)


func _on_host_area_entered(area: Area2D) -> void:
	if area is Word:
		_breathe()


func _on_sight_body_entered(body: Node2D) -> void:
	if body is Player:
		_player = body
		_breathe()


func _on_sight_body_exited(body: Node2D) -> void:
	if body is Player:
		_lose_breath()
