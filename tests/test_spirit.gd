extends GutTest

const PLAYER: PackedScene = preload("res://scenes/player/player.tscn")
const SPIRIT: PackedScene = preload("res://scenes/spirit/shouting_spirit.tscn")
const NEAR: float = 30.0
const FAR: float = 150.0
const OUT_OF_SIGHT: float = 400.0

var _player: Player
var _spirit: ShoutingSpirit
var _cycle: float


func before_each() -> void:
	Gifts.add(Gifts.Gift.WORD)
	_player = PLAYER.instantiate()
	_player.gravity = 0.0
	add_child_autofree(_player)


func after_each() -> void:
	Gifts.remove(Gifts.Gift.WORD)
	Input.action_release("speak")


func test_shouts_at_a_player_on_its_left() -> void:
	_add_spirit(FAR)
	assert_lt(await _next_shout_moves(), 0.0)


func test_shouts_at_a_player_on_its_right() -> void:
	_add_spirit(-FAR)
	assert_gt(await _next_shout_moves(), 0.0)


func test_is_silent_while_nobody_is_in_sight() -> void:
	_add_spirit(OUT_OF_SIGHT)
	await wait_seconds(_cycle * 1.5)
	assert_signal_emit_count(_spirit, "child_entered_tree", 0)


func test_an_early_strike_only_takes_the_breath_away() -> void:
	_add_spirit(NEAR)
	await wait_seconds(_spirit.breath_time * 0.5)
	await _speak()
	await wait_seconds(_cycle * 0.8)
	assert_signal_emit_count(_spirit, "child_entered_tree", 0)
	await wait_seconds(_cycle * 0.3)
	assert_signal_emit_count(_spirit, "child_entered_tree", 1)
	assert_true(_spirit.has_node("%Breath"))


func test_a_strike_at_full_drives_the_spirit_out() -> void:
	_add_spirit(NEAR)
	await _strike_at_full()
	assert_gt(await _next_shout_moves(), 0.0, "flees from the player")
	assert_false(_spirit.has_node("%Breath"))
	await wait_seconds(_cycle * 1.5)
	assert_signal_emit_count(_spirit, "child_entered_tree", 1, "never shouts again")


func test_the_last_cry_flees_from_where_the_player_is_by_then() -> void:
	_add_spirit(NEAR)
	await _strike_at_full()
	_player.position.x = NEAR * 2.0
	assert_lt(await _next_shout_moves(), 0.0)


func test_whoever_is_free_keeps_the_light_and_is_not_struck() -> void:
	_add_spirit(NEAR)
	var host: Target = _spirit.get_node("Host")
	var body: ColorRect = host.get_node("Body")
	var rest: float = body.position.x
	await _strike_at_full()
	await wait_seconds(_cycle * 1.5)
	assert_eq(body.color, host.free_color)
	await _speak()
	assert_eq(body.color, host.free_color)
	assert_eq(body.position.x, rest)


func _add_spirit(x: float) -> void:
	_spirit = SPIRIT.instantiate()
	_spirit.position.x = x
	_cycle = _spirit.breath_time + _spirit.hold_time
	add_child_autofree(_spirit)
	watch_signals(_spirit)


func _strike_at_full() -> void:
	await wait_seconds(_spirit.breath_time + _spirit.hold_time * 0.5)
	await _speak()


func _speak() -> void:
	Input.action_press("speak")
	await wait_physics_frames(3)
	Input.action_release("speak")


## Returns how far the next shout gets in a few steps, negative to the left.
func _next_shout_moves() -> float:
	await wait_for_signal(_spirit.child_entered_tree, _cycle * 1.5)
	var shout: Shout = _spirit.get_child(-1)
	var start: float = shout.position.x
	await wait_physics_frames(5)
	return shout.position.x - start
