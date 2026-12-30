extends GameTest

const CALM_STORM: Gifts.Gift = Gifts.Gift.CALM_STORM


func before_each() -> void:
	await _start_in("gift", Vector2(230.0, 320.0))
	await _walk_to("gift", 264.0)


func test_taking_the_gift_does_not_bury() -> void:
	assert_true(Gifts.has(CALM_STORM))
	for x: float in [230.0, 264.0]:
		await _walk_to("gift", x)
	await wait_physics_frames(30)
	assert_eq(World.state, World.State.BEFORE)


func test_returning_without_the_gift_buries() -> void:
	var black: ColorRect = _game.get_node("Fade/Black")
	Gifts.remove(CALM_STORM)
	await _walk_to("gift", 230.0)
	assert_eq(World.state, World.State.BEFORE)
	Input.action_press("move_right")
	await wait_until(func() -> bool: return World.state == World.State.AFTER, 3.0)
	var buried_x: float = _player.position.x
	await wait_physics_frames(90)
	assert_eq(_player.position.x, buried_x, "held under the black screen")
	assert_eq(black.modulate.a, 1.0)
	_release()

	await wait_until(func() -> bool: return _player.is_physics_processing(), 8.0)
	assert_eq(black.modulate.a, 0.0)
	assert_false(_game.map.has_node("Before"))
	assert_true(_game.map.has_node("After"))
	await _walk_to("gift", 270.0)
	await _tap_jump()
	assert_true(await _arrives_in("hub"), "leaves through the roof")
