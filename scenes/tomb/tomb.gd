extends Area2D

@export var gift: Gifts.Gift = Gifts.Gift.CALM_STORM
@export var pickup: Area2D


func _ready() -> void:
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	if body is Player and not is_instance_valid(pickup) and not Gifts.has(gift):
		World.state = World.State.AFTER
