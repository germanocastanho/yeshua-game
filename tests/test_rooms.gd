extends GutTest

const GAME: PackedScene = preload("res://scenes/game/game.tscn")
const TIMEOUT: int = 400

var _game: Node2D
var _player: Player


func before_each() -> void:
	_game = GAME.instantiate()
	add_child_autofree(_game)
	_player = _game.get_node("Player")
	await wait_physics_frames(5)


func after_each() -> void:
	_release()
	Gifts.remove(Gifts.Gift.CALM_STORM)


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
	assert_true(await _walk_to("end", 200.0), "crosses silenced wind")
	assert_true((_game.map.get_node("Goal") as Goal).reached)


func _reach_gift_room() -> void:
	assert_true(await _walk_to("hub", 200.0, true), "start to hub")
	assert_true(await _walk_to("climb", 250.0), "hub to climb")
	assert_true(await _walk_to("climb", 24.0), "off the platforms")
	assert_true(await _walk_to("gift", 236.0), "climb to gift")


func _room() -> String:
	return (_game.map as Node).scene_file_path.get_file().get_basename()


func _release() -> void:
	for action: String in ["move_left", "move_right", "jump", "use_gift"]:
		Input.action_release(action)


func _steer(x: float) -> void:
	Input.action_release("move_left")
	Input.action_release("move_right")
	if absf(x - _player.position.x) > 3.0:
		Input.action_press("move_right" if x > _player.position.x else "move_left")


func _tap_jump() -> void:
	Input.action_press("jump")
	await wait_physics_frames(2)
	Input.action_release("jump")


func _use_gift() -> void:
	Input.action_press("use_gift")
	await wait_physics_frames(3)
	Input.action_release("use_gift")


func _walk_to(room: String, x: float, jumping: bool = false) -> bool:
	for frame: int in TIMEOUT:
		if _room() == room:
			_steer(x)
			if absf(x - _player.position.x) <= 3.0 and _player.is_on_floor():
				_release()
				return true
		else:
			_steer(_exit_x(_room(), room))
		if jumping and _player.is_on_wall() and _player.is_on_floor():
			await _tap_jump()
		await wait_physics_frames(1)
	_release()
	gut.p("stuck in %s at %s" % [_room(), _player.position])
	return false


func _exit_x(from: String, to: String) -> float:
	if from == "gift":
		return -100.0
	if from == "hub" and to == "climb":
		return 240.0
	return 1000.0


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
