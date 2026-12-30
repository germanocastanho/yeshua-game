extends Area2D

@export var fade_time: float = 2.0

@onready var _ending: ColorRect = $Overlay/Ending


func _ready() -> void:
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		body.set_physics_process(false)
		create_tween().tween_property(_ending, "modulate:a", 1.0, fade_time)
