extends Area2D

@export var gift: Gifts.Gift = Gifts.Gift.CALM_STORM


func _ready() -> void:
	if MetSys.register_storable_object(self):
		return
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		Gifts.add(gift)
		MetSys.store_object(self)
		queue_free()
