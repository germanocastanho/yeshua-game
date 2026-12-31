extends GutTest

const PLAYER: PackedScene = preload("res://scenes/player/player.tscn")
const TARGET: PackedScene = preload("res://scenes/target/target.tscn")
const TARGET_HALF: float = 8.0
const NEAR: float = 30.0

var _player: Player
var _word: Word


func before_each() -> void:
	_player = PLAYER.instantiate()
	_player.gravity = 0.0
	_word = _player.get_node("Word")
	add_child_autofree(_player)


func after_each() -> void:
	Gifts.remove(Gifts.Gift.CALM_STORM)
	Gifts.remove(Gifts.Gift.WORD)
	for action: String in ["move_left", "speak"]:
		Input.action_release(action)


func test_each_press_strikes_once() -> void:
	Gifts.add(Gifts.Gift.WORD)
	var target: Area2D = _add_target(NEAR)
	await _speak()
	assert_signal_emit_count(target, "area_entered", 1)
	await _speak()
	assert_signal_emit_count(target, "area_entered", 2)


func test_another_gift_does_not_give_the_voice() -> void:
	Gifts.add(Gifts.Gift.CALM_STORM)
	var target: Area2D = _add_target(NEAR)
	await _speak()
	assert_signal_emit_count(target, "area_entered", 0)


func test_strikes_the_side_last_moved_to() -> void:
	Gifts.add(Gifts.Gift.WORD)
	var left: Area2D = _add_target(-NEAR)
	var right: Area2D = _add_target(NEAR)
	await _speak()
	assert_signal_emit_count(left, "area_entered", 0)
	assert_signal_emit_count(right, "area_entered", 1)
	Input.action_press("move_left")
	await wait_physics_frames(2)
	Input.action_release("move_left")
	await _speak()
	assert_signal_emit_count(left, "area_entered", 1)
	assert_signal_emit_count(right, "area_entered", 1)


func test_strikes_up_to_its_reach() -> void:
	Gifts.add(Gifts.Gift.WORD)
	var target: Area2D = _add_target(_word.reach + TARGET_HALF - 2.0)
	await _speak()
	assert_signal_emit_count(target, "area_entered", 1)


func test_does_not_strike_beyond_its_reach() -> void:
	Gifts.add(Gifts.Gift.WORD)
	var target: Area2D = _add_target(_word.reach + TARGET_HALF + 2.0)
	await _speak()
	assert_signal_emit_count(target, "area_entered", 0)


func test_each_gift_has_its_own_sign() -> void:
	assert_false(_word.visible)
	Gifts.add(Gifts.Gift.WORD)
	assert_true(_word.visible)
	assert_eq(_player.body.color, _player.plain_color)
	Gifts.add(Gifts.Gift.CALM_STORM)
	assert_true(_word.visible)
	assert_eq(_player.body.color, _player.gifted_color)


func _add_target(x: float) -> Area2D:
	var target: Area2D = TARGET.instantiate()
	target.position.x = x
	add_child_autofree(target)
	watch_signals(target)
	return target


## Holds the button for longer than a burst lasts.
func _speak() -> void:
	Input.action_press("speak")
	await wait_seconds(_word.duration * 2.0)
	Input.action_release("speak")
	await wait_physics_frames(2)
