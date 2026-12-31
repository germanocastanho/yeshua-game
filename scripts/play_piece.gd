extends "res://scenes/game/game.gd"
## Opens the game right before the current piece of TODO.md.
## Usage: godot --scene res://scripts/play_piece.tscn


func _ready() -> void:
	Gifts.add(Gifts.Gift.WORD)
	super()
