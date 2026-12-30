extends GameTest

const CALM_STORM: Gifts.Gift = Gifts.Gift.CALM_STORM


func test_the_wind_returns_once_the_color_fills_the_block() -> void:
	await _lose_the_gift()
	assert_true((_game.map.get_node("Goal") as Goal).reached)
	assert_false(Gifts.has(CALM_STORM))

	var held_at: Vector2 = _player.position
	Input.action_press("move_left")
	await wait_physics_frames(20)
	assert_eq(_player.position, held_at, "held while the color leaves")
	assert_false((_game.map.get_node("Before/Wind") as Wind).monitoring, "silent")
	_release()

	await wait_until(func() -> bool: return _player.is_physics_processing(), 3.0)
	assert_eq(_color().get_global_rect(), _block().get_global_rect())
	await wait_physics_frames(90)
	assert_between(_player.position.x, 0.0, 96.0, "pushed off the block")
	assert_eq(_room(), "end")

	await _use_gift()
	Input.action_press("move_right")
	await wait_physics_frames(120)
	assert_lt(_player.position.x, 110.0, "the button does nothing")


func test_the_block_keeps_the_color() -> void:
	await _start_in("end", Vector2(40.0, 144.0))
	assert_false(_color().visible)
	_game.free()

	await _lose_the_gift()
	assert_true(await _walk_to("hub", 624.0), "out of the room")
	assert_true(await _walk_to("end", 20.0), "and back")
	assert_true(_color().visible)
	assert_eq(_color().get_global_rect(), _block().get_global_rect())
	assert_false(Gifts.has(CALM_STORM))


func test_the_gift_does_not_grow_back() -> void:
	await _start_in("gift", Vector2(230.0, 320.0))
	await _walk_to("gift", 264.0)
	assert_true(Gifts.has(CALM_STORM))
	Gifts.remove(CALM_STORM)
	await _game.call("load_room", _game.map.scene_file_path)
	await wait_physics_frames(2)
	assert_false(_game.map.has_node("GiftPickup"))
	await _walk_to("gift", 230.0)
	await _walk_to("gift", 264.0)
	assert_false(Gifts.has(CALM_STORM))


func _lose_the_gift() -> void:
	await _start_in("end", Vector2(40.0, 144.0))
	Gifts.add(CALM_STORM)
	await _use_gift()
	await _touch_the_block()


func _color() -> ColorRect:
	return _game.map.get_node("Before/GiftLoss/Body")


func _block() -> ColorRect:
	return _game.map.get_node("Goal/Body")
