class_name Shout
extends Area2D
## Crosses the room toward the side it faces and breaks on whatever it meets.

@export var speed: float = 160.0
@export var fade_time: float = 0.15


func _ready() -> void:
	body_entered.connect(_on_body_entered, CONNECT_ONE_SHOT)


func _physics_process(delta: float) -> void:
	position.x += scale.x * speed * delta


func _on_body_entered(_body: Node2D) -> void:
	set_physics_process(false)
	var tween: Tween = create_tween()
	tween.tween_property(self, "modulate:a", 0.0, fade_time)
	tween.tween_callback(queue_free)
