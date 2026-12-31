extends GutTest

const PLAYER: PackedScene = preload("res://scenes/player/player.tscn")
const WIND: PackedScene = preload("res://scenes/wind/wind.tscn")
const WIND_START: float = 100.0
const WIND_END: float = 300.0

var _player: Player
var _wind: Wind


func before_each() -> void:
	var ground := StaticBody2D.new()
	ground.add_child(_make_shape(Vector2(2000.0, 16.0)))
	ground.position = Vector2(0.0, 8.0)
	add_child_autofree(ground)

	_wind = WIND.instantiate()
	_wind.position = Vector2((WIND_START + WIND_END) / 2.0, -100.0)
	_wind.add_child(_make_shape(Vector2(WIND_END - WIND_START, 200.0)))
	add_child_autofree(_wind)

	_player = PLAYER.instantiate()
	_player.position = Vector2(0.0, -16.0)
	add_child_autofree(_player)
	await wait_physics_frames(5)


func after_each() -> void:
	Gifts.remove(Gifts.Gift.CALM_STORM)
	Gifts.remove(Gifts.Gift.WORD)
	for action: String in ["move_right", "jump", "use_gift", "speak"]:
		Input.action_release(action)


func test_wind_stops_a_jumping_player() -> void:
	assert_lt(await _farthest_x_while_jumping(), WIND_START + 32.0)


func test_button_without_gift_does_nothing() -> void:
	Input.action_press("use_gift")
	assert_lt(await _farthest_x_while_jumping(), WIND_START + 32.0)


func test_word_does_not_silence_the_wind() -> void:
	Gifts.add(Gifts.Gift.WORD)
	Input.action_press("use_gift")
	Input.action_press("speak")
	assert_lt(await _farthest_x_while_jumping(), WIND_START + 32.0)


func test_gift_opens_the_way() -> void:
	Gifts.add(Gifts.Gift.CALM_STORM)
	Input.action_press("use_gift")
	assert_gt(await _farthest_x_while_jumping(), WIND_END)


func test_owning_the_gift_is_not_enough() -> void:
	Gifts.add(Gifts.Gift.CALM_STORM)
	assert_lt(await _farthest_x_while_jumping(), WIND_START + 32.0)


func test_silencing_from_inside_clears_the_push() -> void:
	_player.position.x = 200.0
	await wait_physics_frames(3)
	assert_eq(_player.wind, _wind.push)
	Gifts.add(Gifts.Gift.CALM_STORM)
	Input.action_press("use_gift")
	await wait_physics_frames(3)
	assert_eq(_player.wind, Vector2.ZERO)


func test_removing_the_wind_clears_the_push() -> void:
	_player.position.x = 200.0
	await wait_physics_frames(3)
	remove_child(_wind)
	await wait_physics_frames(3)
	assert_eq(_player.wind, Vector2.ZERO)


func test_upward_wind_lifts_the_player() -> void:
	_wind.push = Vector2(0.0, -160.0)
	_player.position.x = 200.0
	await wait_physics_frames(60)
	assert_lt(_player.position.y, -100.0)
	assert_almost_eq(_player.velocity.y, -160.0, 0.1)


func _farthest_x_while_jumping() -> float:
	var farthest: float = _player.position.x
	Input.action_press("move_right")
	for frame: int in 300:
		if _player.is_on_floor():
			Input.action_press("jump")
		else:
			Input.action_release("jump")
		await wait_physics_frames(1)
		farthest = maxf(farthest, _player.position.x)
	return farthest


func _make_shape(size: Vector2) -> CollisionShape2D:
	var collision := CollisionShape2D.new()
	collision.name = "Shape"
	var shape := RectangleShape2D.new()
	shape.size = size
	collision.shape = shape
	return collision
