extends GameTest

const CALM_STORM: Gifts.Gift = Gifts.Gift.CALM_STORM


func test_the_end_silences_the_gift_and_the_wind_returns() -> void:
	await _start_in("end", Vector2(40.0, 144.0))
	Gifts.add(CALM_STORM)
	await _use_gift()
	Input.action_press("move_right")
	await wait_until(func() -> bool: return not Gifts.has(CALM_STORM), 5.0)
	assert_true((_game.map.get_node("Goal") as Goal).reached)
	assert_false(Gifts.has(CALM_STORM))

	_release()
	await wait_physics_frames(90)
	assert_between(_player.position.x, 0.0, 96.0, "pushed off the block")
	assert_eq(_room(), "end")

	await _use_gift()
	Input.action_press("move_right")
	await wait_physics_frames(120)
	assert_lt(_player.position.x, 110.0, "the button does nothing")


func test_the_gift_does_not_grow_back() -> void:
	await _start_in("gift", Vector2(230.0, 144.0))
	await _walk_to("gift", 264.0)
	assert_true(Gifts.has(CALM_STORM))
	Gifts.remove(CALM_STORM)
	await _game.call("load_room", _game.map.scene_file_path)
	await wait_physics_frames(2)
	assert_false(_game.map.has_node("GiftPickup"))
	await _walk_to("gift", 230.0)
	await _walk_to("gift", 264.0)
	assert_false(Gifts.has(CALM_STORM))
