extends "res://scenes/game/game.gd"
## Opens the game right before the current piece of docs/ROADMAP.md.
## Usage: godot --scene res://scripts/play_piece.tscn


func _ready() -> void:
	World.state = World.State.AFTER
	super()
