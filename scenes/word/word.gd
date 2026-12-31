class_name Word
extends Area2D
## A burst of voice that strikes whatever stands in front of the speaker.
## The origin is the middle of the speaker, at the height of the mouth.

const WAVES: int = 3
const SPREAD: float = PI / 6.0
const POINTS: int = 12
const THICKNESS: float = 2.0

@export var reach: float = 40.0
@export var duration: float = 0.15

@onready var _shape: CollisionShape2D = $Shape


func _ready() -> void:
	(_shape.shape as RectangleShape2D).size = Vector2(reach, 2.0 * reach * sin(SPREAD))
	_shape.position.x = reach / 2.0
	Gifts.changed.connect(_update_visibility)
	_update_visibility()


func _draw() -> void:
	for wave: int in range(1, WAVES + 1):
		var radius: float = reach * wave / WAVES
		draw_arc(Vector2.ZERO, radius, -SPREAD, SPREAD, POINTS, Color.WHITE, THICKNESS)


func face(side: float) -> void:
	if _shape.disabled:
		scale.x = side


func speak() -> void:
	if not _shape.disabled:
		return
	_shape.disabled = false
	self_modulate.a = 1.0
	var tween: Tween = create_tween()
	tween.tween_property(self, "self_modulate:a", 0.0, duration)
	await tween.finished
	_shape.disabled = true


func _update_visibility() -> void:
	visible = Gifts.has(Gifts.Gift.WORD)
