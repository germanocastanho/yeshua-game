class_name Target
extends Area2D
## Someone the voice can reach: flashes and recoils with each strike, until set free.

@export var recoil: float = 4.0
@export var recovery_time: float = 0.25
@export var free_color: Color = Color(0.75, 0.75, 0.78)
@export var calm_breath_time: float = 1.2

var _tween: Tween

@onready var _body: ColorRect = $Body
@onready var _color: Color = _body.color
@onready var _rest: Vector2 = _body.position


func _ready() -> void:
	area_entered.connect(_on_area_entered)


## The light of the voice stays with them, and they breathe by themselves.
func set_free() -> void:
	area_entered.disconnect(_on_area_entered)
	_restart_tween()
	_body.position = _rest
	_body.color = Color.WHITE
	_tween.tween_property(_body, "color", free_color, calm_breath_time)
	_tween.tween_callback(_breathe)


func _on_area_entered(area: Area2D) -> void:
	if area is Word:
		_show_strike(signf(global_position.x - area.global_position.x))


func _show_strike(side: float) -> void:
	_restart_tween()
	_body.color = Color.WHITE
	_body.position.x = _rest.x + side * recoil
	_tween.set_parallel()
	_tween.tween_property(_body, "color", _color, recovery_time)
	_tween.tween_property(_body, "position", _rest, recovery_time)


func _breathe() -> void:
	_restart_tween()
	_tween.set_loops().set_trans(Tween.TRANS_SINE)
	for top: float in [_rest.y + 1.0, _rest.y]:
		_tween.tween_property(_body, "offset_top", top, calm_breath_time)


func _restart_tween() -> void:
	if _tween:
		_tween.kill()
	_tween = create_tween()
