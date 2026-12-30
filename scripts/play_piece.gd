extends "res://scenes/game/game.gd"
## Opens the game right before the current piece of docs/ROADMAP.md.
## Usage: godot --scene res://scripts/play_piece.tscn


func _ready() -> void:
	super()
	MetSys.save_data.stored_objects[&"gift/./GiftPickup"] = true
	Gifts.add(Gifts.Gift.CALM_STORM)
