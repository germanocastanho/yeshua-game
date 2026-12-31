extends Area2D
## Stands still, and flashes and recoils each time the voice strikes it.

@export var recoil: float = 4.0
@export var recovery_time: float = 0.25

var _tween: Tween

@onready var _body: ColorRect = $Body
@onready var _color: Color = _body.color
@onready var _rest: Vector2 = _body.position


func _ready() -> void:
	area_entered.connect(_on_area_entered)


func _on_area_entered(area: Area2D) -> void:
	if area is Word:
		_show_strike(signf(global_position.x - area.global_position.x))


func _show_strike(side: float) -> void:
	if _tween:
		_tween.kill()
	_body.color = Color.WHITE
	_body.position.x = _rest.x + side * recoil
	_tween = create_tween().set_parallel()
	_tween.tween_property(_body, "color", _color, recovery_time)
	_tween.tween_property(_body, "position", _rest, recovery_time)
