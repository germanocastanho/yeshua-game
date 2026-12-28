class_name Wind
extends Area2D

## Requires a CollisionShape2D child named "Shape" with a RectangleShape2D.

@export var push: float = -220.0
@export var streaks_per_tile: float = 0.35

@onready var _shape: CollisionShape2D = $Shape
@onready var _streaks: CPUParticles2D = $Streaks


func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	_fit_streaks()


func silence() -> void:
	set_deferred("monitoring", false)
	_streaks.emitting = false


func _fit_streaks() -> void:
	var size: Vector2 = (_shape.shape as RectangleShape2D).size
	_streaks.position = _shape.position
	_streaks.emission_rect_extents = size / 2.0
	_streaks.amount = maxi(1, roundi(size.x * size.y / 256.0 * streaks_per_tile))
	_streaks.direction = Vector2(signf(push), 0.0)
	_streaks.initial_velocity_min = absf(push)
	_streaks.initial_velocity_max = absf(push)


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		(body as Player).wind += push


func _on_body_exited(body: Node2D) -> void:
	if body is Player:
		(body as Player).wind -= push
