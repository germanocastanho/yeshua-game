class_name Wind
extends Area2D

## Requires a CollisionShape2D child named "Shape" with a RectangleShape2D.

@export var push: Vector2 = Vector2(-220.0, 0.0)
@export var streaks_per_tile: float = 0.35

@onready var _shape: CollisionShape2D = $Shape
@onready var _streaks: CPUParticles2D = $Streaks


func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	Gifts.changed.connect(_on_gifts_changed)
	_fit_streaks()


func silence() -> void:
	_set_blowing(false)


func _set_blowing(blowing: bool) -> void:
	set_deferred("monitoring", blowing)
	_streaks.emitting = blowing


func _fit_streaks() -> void:
	var size: Vector2 = (_shape.shape as RectangleShape2D).size
	_streaks.position = _shape.position
	_streaks.emission_rect_extents = size / 2.0
	_streaks.amount = maxi(1, roundi(size.x * size.y / 256.0 * streaks_per_tile))
	_streaks.direction = push.normalized()
	_streaks.initial_velocity_min = push.length()
	_streaks.initial_velocity_max = push.length()
	_streaks.angle_min = rad_to_deg(push.angle())
	_streaks.angle_max = _streaks.angle_min


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		(body as Player).wind += push


func _on_body_exited(body: Node2D) -> void:
	if body is Player:
		(body as Player).wind -= push


func _on_gifts_changed() -> void:
	if not Gifts.has(Gifts.Gift.CALM_STORM):
		_set_blowing(true)
