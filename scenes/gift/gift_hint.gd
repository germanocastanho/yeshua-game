extends Label

@export var gift: Gifts.Gift = Gifts.Gift.CALM_STORM


func _ready() -> void:
	if not Input.get_connected_joypads().is_empty():
		text += "_GAMEPAD"
	Gifts.changed.connect(_update_visibility)
	_update_visibility()


func _update_visibility() -> void:
	visible = Gifts.has(gift)
