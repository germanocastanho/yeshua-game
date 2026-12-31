extends GameTest
## Random inputs from every room, in both states, with and without the gift: nobody may
## leave the map or stay frozen. It takes about a minute, so check.sh leaves it out:
## godot --headless --fixed-fps 60 -s addons/gut/gut_cmdln.gd -gdir=res://tests/fuzz -gexit

const CALM_STORM: Gifts.Gift = Gifts.Gift.CALM_STORM
const FRAMES: int = 3600
const FRAMES_PER_INPUT: int = 20
const LONGEST_FREEZE: int = 600
const SPOTS: Dictionary[String, Vector2] = {
	"start": Vector2(100.0, 100.0),
	"hub": Vector2(320.0, 100.0),
	"climb": Vector2(40.0, 320.0),
	"gift": Vector2(230.0, 320.0),
	"end": Vector2(60.0, 100.0),
}

var _random := RandomNumberGenerator.new()


func before_all() -> void:
	if OS.has_environment("SEED"):
		_random.seed = OS.get_environment("SEED").to_int()
	gut.p("SEED=%d" % _random.seed)


func test_before_without_the_gift() -> void:
	await _play_everywhere(World.State.BEFORE, false)


func test_before_with_the_gift() -> void:
	await _play_everywhere(World.State.BEFORE, true)


func test_after_without_the_gift() -> void:
	await _play_everywhere(World.State.AFTER, false)


func test_after_with_the_gift() -> void:
	await _play_everywhere(World.State.AFTER, true)


func test_practice_with_word() -> void:
	await _start_in("practice", Vector2(136.0, 100.0))
	Gifts.add(Gifts.Gift.WORD)
	assert_eq(await _play_at_random(), "")


func _play_everywhere(state: World.State, gifted: bool) -> void:
	for room: String in SPOTS:
		World.state = state
		await _start_in(room, SPOTS[room])
		if gifted:
			Gifts.add(CALM_STORM)
		assert_eq(await _play_at_random(), "", "from %s" % room)
		_game.free()
		Gifts.remove(CALM_STORM)


func _play_at_random() -> String:
	var frozen: int = 0
	for frame: int in FRAMES:
		if frame % FRAMES_PER_INPUT == 0:
			_press_at_random()
		await get_tree().physics_frame
		if not is_instance_valid(_game.map):
			continue
		if MetSys.map_data.get_assigned_scene_at(MetSys.last_player_position) == "":
			return "off the map in %s at %s" % [_room(), _player.position]
		frozen = 0 if _player.is_physics_processing() else frozen + 1
		if frozen > 0 and _room() == "start":
			return ""
		if frozen > LONGEST_FREEZE:
			return "frozen in %s at %s" % [_room(), _player.position]
	return ""


func _press_at_random() -> void:
	_release()
	var direction: float = _random.randf()
	if direction < 0.9:
		Input.action_press("move_left" if direction < 0.45 else "move_right")
	if _random.randf() < 0.5:
		Input.action_press("jump")
	if _random.randf() < 0.1:
		Input.action_press("use_gift")
	if _random.randf() < 0.3:
		Input.action_press("speak")
