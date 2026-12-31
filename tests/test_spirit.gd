extends GutTest

const PLAYER: PackedScene = preload("res://scenes/player/player.tscn")
const SPIRIT: PackedScene = preload("res://scenes/spirit/shouting_spirit.tscn")
const NEAR: float = 30.0
const FAR: float = 150.0
const OUT_OF_SIGHT: float = 400.0

var _spirit: ShoutingSpirit


func before_each() -> void:
	var player: Player = PLAYER.instantiate()
	player.gravity = 0.0
	add_child_autofree(player)


func after_each() -> void:
	Gifts.remove(Gifts.Gift.WORD)
	Input.action_release("speak")


func test_shouts_at_a_player_on_its_left() -> void:
	assert_lt(await _first_shout_from(FAR), 0.0)


func test_shouts_at_a_player_on_its_right() -> void:
	assert_gt(await _first_shout_from(-FAR), 0.0)


func test_is_silent_while_nobody_is_in_sight() -> void:
	_add_spirit(OUT_OF_SIGHT)
	await wait_seconds(_spirit.breath_time * 1.5)
	assert_signal_emit_count(_spirit, "child_entered_tree", 0)


func test_the_voice_takes_the_breath_away() -> void:
	Gifts.add(Gifts.Gift.WORD)
	_add_spirit(NEAR)
	await wait_seconds(_spirit.breath_time * 0.75)
	Input.action_press("speak")
	await wait_seconds(_spirit.breath_time * 0.75)
	assert_signal_emit_count(_spirit, "child_entered_tree", 0)
	await wait_seconds(_spirit.breath_time * 0.5)
	assert_signal_emit_count(_spirit, "child_entered_tree", 1)


func _add_spirit(x: float) -> void:
	_spirit = SPIRIT.instantiate()
	_spirit.position.x = x
	add_child_autofree(_spirit)
	watch_signals(_spirit)


## Returns how far the shout got from the spirit in a few steps.
func _first_shout_from(x: float) -> float:
	_add_spirit(x)
	await wait_for_signal(_spirit.child_entered_tree, _spirit.breath_time * 1.5)
	var shout: Shout = _spirit.get_child(-1)
	await wait_physics_frames(5)
	return shout.position.x
