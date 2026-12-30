extends GameTest

const OPENINGS: Dictionary[String, Vector2] = {
	"hub": Vector2(592.0, 168.0),
	"climb": Vector2(312.0, 32.0),
	"gift": Vector2(272.0, 184.0),
	"end": Vector2(312.0, 128.0),
}


func test_openings_are_closed_before() -> void:
	for room: String in OPENINGS:
		assert_true(await _is_solid(room, OPENINGS[room]), room)


func test_openings_are_open_after() -> void:
	World.state = World.State.AFTER
	for room: String in OPENINGS:
		assert_false(await _is_solid(room, OPENINGS[room]), room)


func test_the_wind_lifts_from_the_tomb_to_the_far_side() -> void:
	World.state = World.State.AFTER
	await _start_in("gift", Vector2(264.0, 320.0))
	await wait_physics_frames(60)
	assert_almost_eq(_player.position.y, 320.0, 1.0, "waits for the player to jump")
	await _tap_jump()
	assert_true(await _arrives_in("hub"), "lifted")
	assert_gt(_player.position.x, 576.0)
	assert_true(await _walk_to("end", 440.0), "hub to the chamber")


func test_the_tomb_door_stays_blocked() -> void:
	World.state = World.State.AFTER
	await _start_in("gift", Vector2(230.0, 320.0))
	Input.action_press("move_left")
	await wait_physics_frames(200)
	assert_eq(_room(), "gift")
	assert_gt(_player.position.x, 180.0)


func test_the_tunnel_is_a_shortcut_to_the_far_side() -> void:
	World.state = World.State.AFTER
	await _start_in("climb", Vector2(272.0, 32.0))
	Input.action_press("move_right")
	assert_true(await _arrives_in("gift"), "enters the tunnel")
	assert_true(await _arrives_in("hub"), "lifted")
	assert_gt(_player.position.x, 576.0)


func test_the_chamber_returns_the_gift_for_good() -> void:
	World.state = World.State.AFTER
	await _start_in("end", Vector2(20.0, 144.0))
	assert_true(await _walk_to("end", 440.0), "into the chamber")
	assert_true(Gifts.has(Gifts.Gift.CALM_STORM))
	assert_true(await _walk_to("end", 20.0), "past the block again")
	assert_true(Gifts.has(Gifts.Gift.CALM_STORM))


func _is_solid(room: String, point: Vector2) -> bool:
	await _start_in(room, Vector2(100.0, 100.0))
	var query := PhysicsPointQueryParameters2D.new()
	query.position = point
	var space: PhysicsDirectSpaceState2D = _player.get_world_2d().direct_space_state
	var solid: bool = not space.intersect_point(query).is_empty()
	_game.free()
	return solid
