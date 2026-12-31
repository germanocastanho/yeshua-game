extends SceneTree
## Plays an exported build from start to end. Exits with 1 as soon as something fails.
## Usage: see build_windows.sh. Run it from outside the project folder.

const CALM_STORM: int = 0
const AFTER: int = 1
const PATIENCE: int = 900
const EXITS: Dictionary[String, float] = {
	"start>hub": 1000.0,
	"hub>climb": 240.0,
	"climb>gift": 1000.0,
	"gift>climb": -100.0,
	"climb>hub": 1000.0,
	"hub>end": 1000.0,
	"end>hub": -100.0,
	"hub>start": -100.0,
}
const STAIRS: Array[Vector2] = [
	Vector2(76.0, 40.0),
	Vector2(50.0, 88.0),
	Vector2(98.0, 136.0),
	Vector2(146.0, 184.0),
	Vector2(194.0, 232.0),
	Vector2(242.0, 272.0),
]

var _failed: bool = false
var _game: Node
var _player: CharacterBody2D
var _gifts: Node
var _world: Node


func _init() -> void:
	process_frame.connect(_run, CONNECT_ONE_SHOT)


func _run() -> void:
	change_scene_to_file(ProjectSettings.get_setting("application/run/main_scene"))
	await _wait(10)
	_game = current_scene
	_player = _game.get_node("Player")
	_gifts = root.get_node("Gifts")
	_world = root.get_node("World")
	for step: Callable in [_take_the_gift, _lose_it, _rise, _find_it_again, _finish]:
		await step.call()
		if _failed:
			quit(1)
			return
	print("ROBOT: the whole route works")
	quit()


func _take_the_gift() -> void:
	await _walk("hub", 200.0)
	await _descend()
	await _walk("gift", 264.0)
	_expect("the gift is taken", _gifts.has(CALM_STORM))
	var hint: Label = _game.map.get_node("GiftHint")
	_expect("the hint is translated", hint.visible and tr(hint.text) != hint.text)
	await _tap("use_gift")


func _lose_it() -> void:
	await _walk("climb", 270.0)
	for step: Vector2 in STAIRS:
		await _hop(step.x, step.y)
	await _walk("climb", 274.0)
	await _tap("jump")
	Input.action_press("move_right")
	await _until(func() -> bool: return _room() == "hub" and _player.position.x > 288.0)
	await _tap("use_gift")
	await _walk("end", 60.0)
	await _tap("use_gift")
	Input.action_press("move_right")
	await _until(func() -> bool: return not _gifts.has(CALM_STORM))
	await _until(func() -> bool: return _player.is_physics_processing())
	_expect("the block takes the gift", not _gifts.has(CALM_STORM))


func _rise() -> void:
	await _walk("hub", 340.0)
	await _descend()
	Input.action_press("move_right")
	await _until(func() -> bool: return _world.state == AFTER)
	await _until(func() -> bool: return _player.is_physics_processing())
	await _walk("gift", 270.0)
	await _tap("jump")
	await _until(func() -> bool: return _room() == "hub")
	_expect("the wind lifts out of the tomb", _player.position.x > 576.0)


func _find_it_again() -> void:
	await _walk("end", 440.0)
	_expect("the chamber returns the gift", _gifts.has(CALM_STORM))


func _finish() -> void:
	await _walk("hub", 298.0)
	Input.action_press("move_left")
	await _tap("jump")
	await _until(func() -> bool: return _player.is_on_floor())
	await _walk("start", 60.0)
	Input.action_press("move_left")
	await _until(func() -> bool: return not _player.is_physics_processing())
	var ending: Control = _game.map.get_node("After/Finish/Overlay/Ending")
	await _until(func() -> bool: return ending.modulate.a == 1.0)
	var message: Label = ending.get_node("Message")
	_expect("the ending is translated", tr(message.text) != message.text)


func _expect(what: String, happened: bool) -> void:
	if _failed:
		return
	_failed = not happened
	var result: String = "ok" if happened else "FAILED in %s" % _room()
	print("ROBOT: %s, %s" % [what, result])


func _wait(frames: int) -> void:
	for frame: int in frames:
		await physics_frame


func _until(ready: Callable) -> void:
	for frame: int in PATIENCE:
		if ready.call():
			_release()
			return
		await physics_frame
	_release()
	_expect("moves on from %s" % _player.position, false)


func _room() -> String:
	if not is_instance_valid(_game.map):
		return ""
	return (_game.map as Node).scene_file_path.get_file().get_basename()


func _release() -> void:
	Input.action_release("move_left")
	Input.action_release("move_right")


func _steer(x: float) -> void:
	_release()
	if absf(x - _player.position.x) > 3.0:
		Input.action_press("move_right" if x > _player.position.x else "move_left")


func _tap(action: String) -> void:
	Input.action_press(action)
	await _wait(2)
	Input.action_release(action)


func _walk(room: String, x: float) -> void:
	await _until(
		func() -> bool:
			if _player.is_on_wall() and _player.is_on_floor():
				_tap("jump")
			var here: String = _room()
			if here == room:
				_steer(x)
				return absf(x - _player.position.x) <= 3.0 and _player.is_on_floor()
			if here:
				_steer(EXITS["%s>%s" % [here, room]])
			return false
	)


func _descend() -> void:
	await _walk("climb", 250.0)
	await _walk("climb", 24.0)
	await _walk("gift", 236.0)


func _hop(from: float, to: float) -> void:
	await _walk("climb", from)
	await _tap("jump")
	await _until(
		func() -> bool:
			_steer(to)
			return _player.is_on_floor()
	)
	await _wait(10)
