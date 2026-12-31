class_name ShoutingSpirit
extends Node2D
## A spirit that shouts at the player through the person it occupies. It swells with
## each breath, holds it for a moment, and shouts. The voice takes the breath away, or
## drives the spirit out when it strikes while the red fills the person.

const SHOUT: PackedScene = preload("res://scenes/spirit/shout.tscn")
const SWINGS: int = 4
const SWING: float = 2.0

@export var breath_time: float = 1.5
@export var hold_time: float = 0.5
@export var convulsion_time: float = 0.5
@export var exit_time: float = 0.35
@export var last_cry_scale: float = 1.5

var _player: Player
var _tween: Tween

@onready var _host: Target = $Host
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
	_tween = create_tween().set_loops()
	var swelling: PropertyTweener = _tween.tween_property(
		_breath, "scale", Vector2.ONE, breath_time
	)
	swelling.from(_empty).set_trans(Tween.TRANS_QUART).set_ease(Tween.EASE_IN)
	_tween.tween_interval(hold_time)
	_tween.tween_callback(_shout_at_player)


func _lose_breath() -> void:
	if _tween:
		_tween.kill()
	_breath.scale = _empty


func _shout_at_player() -> void:
	_shout(_mouth.position, _player_side())


func _shout(from: Vector2, side: float, loudness: float = 1.0) -> void:
	var shout: Shout = SHOUT.instantiate()
	shout.position = from
	shout.scale = Vector2(side, 1.0) * loudness
	add_child(shout)


## Convulses the person before coming out (Mk 1:26).
func _leave() -> void:
	_host.area_entered.disconnect(_on_host_area_entered)
	_sight.body_entered.disconnect(_on_sight_body_entered)
	_sight.body_exited.disconnect(_on_sight_body_exited)
	_tween.kill()
	_tween = create_tween()
	_tween.tween_method(_shake, 0.0, TAU * SWINGS, convulsion_time)
	_tween.tween_callback(_flee)


## Tears away on the side opposite to the player and flees with a loud cry.
func _flee() -> void:
	_host.set_free()
	var side: float = -_player_side()
	var outside := Vector2(side * _breath.size.x, 0.0)
	_tween = create_tween()
	var tearing: PropertyTweener = _tween.tween_property(
		_breath, "position", outside, exit_time
	)
	tearing.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN)
	_tween.tween_callback(_breath.queue_free)
	_tween.tween_callback(_shout.bind(_mouth.position + outside, side, last_cry_scale))


func _shake(angle: float) -> void:
	_host.position.x = SWING * sin(angle)


func _player_side() -> float:
	return -1.0 if _player.global_position.x < global_position.x else 1.0


func _on_host_area_entered(area: Area2D) -> void:
	if not area is Word:
		return
	if _breath.scale == Vector2.ONE:
		_leave()
	else:
		_breathe()


func _on_sight_body_entered(body: Node2D) -> void:
	if body is Player:
		_player = body
		_breathe()


func _on_sight_body_exited(body: Node2D) -> void:
	if body is Player:
		_lose_breath()
