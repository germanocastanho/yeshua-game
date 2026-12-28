extends GutTest

const PLAYER: PackedScene = preload("res://scenes/player/player.tscn")
const FLOOR_Y: float = 100.0

var _player: Player


func before_each() -> void:
	_add_block(Rect2(-500.0, FLOOR_Y, 1000.0, 16.0))
	_player = PLAYER.instantiate()
	_player.position = Vector2(0.0, FLOOR_Y - 16.0)
	add_child_autofree(_player)
	await wait_physics_frames(5)


func after_each() -> void:
	for action: String in ["move_left", "move_right", "jump"]:
		Input.action_release(action)


func test_runs_at_run_speed() -> void:
	Input.action_press("move_right")
	await wait_physics_frames(30)
	assert_almost_eq(_player.velocity.x, _player.run_speed, 0.1)
	assert_gt(_player.position.x, 0.0)


func test_jump_clears_four_tiles_and_lands() -> void:
	var start_y: float = _player.position.y
	var top_y: float = start_y
	Input.action_press("jump")
	for frame: int in 60:
		await wait_physics_frames(1)
		top_y = minf(top_y, _player.position.y)
	assert_gt(start_y - top_y, 64.0)
	assert_true(_player.is_on_floor())


func test_cannot_jump_in_the_air() -> void:
	_player.position.y -= 200.0
	await wait_physics_frames(3)
	Input.action_press("jump")
	await wait_physics_frames(2)
	assert_gt(_player.velocity.y, 0.0)


func test_wall_stops_player() -> void:
	_add_block(Rect2(50.0, 0.0, 16.0, FLOOR_Y))
	Input.action_press("move_right")
	await wait_physics_frames(60)
	assert_almost_eq(_player.position.x, 44.0, 0.5)


func _add_block(rect: Rect2) -> void:
	var body := StaticBody2D.new()
	var collision := CollisionShape2D.new()
	var shape := RectangleShape2D.new()
	shape.size = rect.size
	collision.shape = shape
	body.position = rect.get_center()
	body.add_child(collision)
	add_child_autofree(body)
