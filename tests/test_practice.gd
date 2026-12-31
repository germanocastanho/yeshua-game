extends GameTest

const START: Vector2 = Vector2(48.0, 144.0)

var _broken_on: Node2D


func before_each() -> void:
	_broken_on = null


func test_the_shout_breaks_on_whoever_stands_still() -> void:
	await _start_in("practice", START)
	await _next_shout()
	await wait_until(_is_broken, 3.0)
	assert_eq(_broken_on, _player)


func test_a_jump_clears_the_shout() -> void:
	await _start_in("practice", START)
	var shout: Shout = await _next_shout()
	var is_close := func() -> bool:
		return _is_broken() or shout.global_position.x < START.x + 40.0
	await wait_until(is_close, 2.0)
	await _tap_jump()
	await wait_until(_is_broken, 3.0)
	assert_eq(_broken_on, _game.map.get_node("Terrain"))


func test_the_hint_names_the_button() -> void:
	await _start_in("practice", START)
	var hint: Label = _game.map.get_node("GiftHint")
	assert_false(hint.visible)
	Gifts.add(Gifts.Gift.WORD)
	assert_true(hint.visible)
	assert_ne(tr(hint.text), hint.text)


func _next_shout() -> Shout:
	var spirit: ShoutingSpirit = _game.map.get_node("ShoutingSpirit")
	await wait_for_signal(spirit.child_entered_tree, spirit.breath_time * 1.5)
	var shout: Shout = spirit.get_child(-1)
	var note := func(body: Node2D) -> void: _broken_on = body
	shout.body_entered.connect(note, CONNECT_ONE_SHOT)
	return shout


func _is_broken() -> bool:
	return _broken_on != null
