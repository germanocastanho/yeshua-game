extends Area2D

@export var lift_time: float = 2.0
@export var look_time: float = 1.5
@export var fade_time: float = 2.0

@onready var _ending: ColorRect = $Overlay/Ending


func _ready() -> void:
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		body.set_physics_process(false)
		get_tree().call_group("game", "lift_darkness", lift_time)
		var tween: Tween = create_tween()
		tween.tween_interval(lift_time + look_time)
		tween.tween_property(_ending, "modulate:a", 1.0, fade_time)
