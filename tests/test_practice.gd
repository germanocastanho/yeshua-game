extends GameTest

const START: Vector2 = Vector2(136.0, 144.0)


func test_every_target_can_be_struck() -> void:
	Gifts.add(Gifts.Gift.WORD)
	await _start_in("practice", START)
	for target: String in ["Left", "Right", "Raised"]:
		watch_signals(_target(target))
	await _strike_from(92.0, "move_left")
	assert_signal_emit_count(_target("Left"), "area_entered", 1)
	await _strike_from(180.0, "move_right")
	assert_signal_emit_count(_target("Right"), "area_entered", 1)
	await _strike_from(238.0, "move_right", true)
	assert_signal_emit_count(_target("Raised"), "area_entered", 1)


func test_the_hint_names_the_button() -> void:
	await _start_in("practice", START)
	var hint: Label = _game.map.get_node("GiftHint")
	assert_false(hint.visible)
	Gifts.add(Gifts.Gift.WORD)
	assert_true(hint.visible)
	assert_ne(tr(hint.text), hint.text)


func _target(target: String) -> Area2D:
	return _game.map.get_node(target)


func _strike_from(x: float, toward: String, jumping: bool = false) -> void:
	assert_true(await _walk_to("practice", x))
	Input.action_press(toward)
	await wait_physics_frames(1)
	Input.action_release(toward)
	if jumping:
		await _tap_jump()
		await wait_physics_frames(15)
	Input.action_press("speak")
	await wait_physics_frames(20)
	_release()
