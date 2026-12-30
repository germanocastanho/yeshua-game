extends GameTest


func before_each() -> void:
	await _start_in("start", Vector2(48.0, 144.0))


func test_wind_blocks_the_end_without_the_gift() -> void:
	assert_true(await _walk_to("hub", 214.0, true), "start to hub")
	await _tap_jump()
	Input.action_press("move_right")
	await wait_physics_frames(300)
	assert_eq(_room(), "hub")
	assert_between(_player.position.x, 288.0, 420.0)


func test_gift_room_holds_the_player_until_the_gift_is_used() -> void:
	await _reach_gift_room()
	var hint: Label = _game.map.get_node("GiftHint")
	assert_false(hint.visible)
	await _walk_to("gift", 264.0)
	assert_true(Gifts.has(Gifts.Gift.CALM_STORM))
	assert_true(hint.visible)
	assert_string_contains(tr(hint.text), "pressione 'E'")
	Input.action_press("move_left")
	await wait_physics_frames(200)
	assert_eq(_room(), "gift")
	assert_gt(_player.position.x, 180.0)


func test_full_route() -> void:
	await _reach_gift_room()
	await _walk_to("gift", 264.0)
	await _use_gift()
	assert_true(await _walk_to("climb", 270.0), "leaves gift room")

	assert_true(await _hop(76.0, 40.0), "step 1")
	assert_true(await _hop(50.0, 88.0), "step 2")
	assert_true(await _hop(98.0, 136.0), "step 3")
	assert_true(await _hop(146.0, 184.0), "step 4")
	assert_true(await _hop(194.0, 232.0), "step 5")
	assert_true(await _hop(242.0, 272.0), "step 6")
	assert_true(await _jump_out_of_climb(), "returns to hub")

	await _use_gift()
	assert_true(await _walk_to("end", 60.0), "crosses silenced wind")
	await _use_gift()
	await _walk_to("end", 200.0)
	assert_true((_game.map.get_node("Goal") as Goal).reached)

	assert_true(await _walk_to("hub", 340.0), "the wind carries back")
	await _descend_to_gift_room()
	Input.action_press("move_right")
	await wait_until(func() -> bool: return World.state == World.State.AFTER, 5.0)
	await wait_until(func() -> bool: return _player.is_physics_processing(), 8.0)
	assert_true(await _walk_to("gift", 270.0), "wakes up in the tomb")
	await _tap_jump()
	assert_true(await _arrives_in("hub"), "lifted out of the tomb")
	assert_true(await _walk_to("hub", 340.0), "west with the wind")
	assert_true(await _jump_over_the_pit(), "over the pit")
	assert_true(await _walk_to("start", 28.0, true), "back to the first wall")
	assert_false(Gifts.has(Gifts.Gift.CALM_STORM))
	await wait_physics_frames(150)
	var ending: ColorRect = _game.map.get_node("After/Finish/Overlay/Ending")
	assert_eq(ending.modulate.a, 1.0)
	assert_string_contains(tr((ending.get_node("Message") as Label).text), "Fim")


func _reach_gift_room() -> void:
	assert_true(await _walk_to("hub", 200.0, true), "start to hub")
	await _descend_to_gift_room()


func _descend_to_gift_room() -> void:
	assert_true(await _walk_to("climb", 250.0), "hub to climb")
	assert_true(await _walk_to("climb", 24.0), "off the platforms")
	assert_true(await _walk_to("gift", 236.0), "climb to gift")


func _hop(takeoff_x: float, landing_x: float) -> bool:
	var start_y: float = _player.position.y
	if not await _walk_to("climb", takeoff_x):
		return false
	await _tap_jump()
	for frame: int in 90:
		_steer(landing_x)
		if _player.is_on_floor():
			break
		await wait_physics_frames(1)
	_release()
	await wait_physics_frames(10)
	gut.p("hop: %s -> %s" % [start_y, _player.position])
	return _player.is_on_floor() and _player.position.y < start_y - 40.0


func _jump_out_of_climb() -> bool:
	await _walk_to("climb", 274.0)
	await _tap_jump()
	Input.action_press("move_right")
	await wait_physics_frames(60)
	_release()
	return _room() == "hub" and _player.position.x > 288.0


func _jump_over_the_pit() -> bool:
	await _walk_to("hub", 298.0)
	Input.action_press("move_left")
	await _tap_jump()
	await wait_until(func() -> bool: return _player.is_on_floor(), 2.0)
	_release()
	return _room() == "hub" and _player.position.x < 224.0
