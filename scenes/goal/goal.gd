class_name Goal
extends Area2D

@export var reached_color: Color = Color(1.0, 0.85, 0.3)

var reached: bool = false

@onready var _body: ColorRect = $Body


func _ready() -> void:
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		reached = true
		_body.color = reached_color
