extends GameTest


func test_the_light_returns_before_the_message() -> void:
	World.state = World.State.AFTER
	await _start_in("start", Vector2(48.0, 144.0))
	var darkness: CanvasModulate = _game.get_node("Darkness")
	var ending: ColorRect = _game.map.get_node("After/Finish/Overlay/Ending")
	assert_ne(darkness.color, Color.WHITE)
	Input.action_press("move_left")
	await wait_until(func() -> bool: return not _player.is_physics_processing(), 3.0)
	await wait_until(func() -> bool: return darkness.color == Color.WHITE, 4.0)
	assert_eq(darkness.color, Color.WHITE, "the room is lit")
	assert_eq(ending.modulate.a, 0.0, "time to look")
	await wait_until(func() -> bool: return ending.modulate.a == 1.0, 6.0)
	assert_eq(ending.modulate.a, 1.0)
