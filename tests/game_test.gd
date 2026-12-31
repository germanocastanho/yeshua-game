class_name GameTest
extends GutTest

const GAME: PackedScene = preload("res://scenes/game/game.tscn")
const TIMEOUT: int = 400

var _game: Node2D
var _player: Player


func after_each() -> void:
	_release()
	if is_instance_valid(_game):
		_game.free()
	for gift: Gifts.Gift in Gifts.Gift.values():
		Gifts.remove(gift)
	World.state = World.State.BEFORE


func _start_in(room: String, at: Vector2) -> void:
	_game = GAME.instantiate()
	_game.set("first_room", "res://scenes/rooms/%s.tscn" % room)
	_player = _game.get_node("Player")
	_player.position = at
	add_child_autofree(_game)
	await wait_physics_frames(5)


func _arrives_in(room: String) -> bool:
	return await wait_until(func() -> bool: return _room() == room, 6.0)


func _room() -> String:
	return (_game.map as Node).scene_file_path.get_file().get_basename()


func _release() -> void:
	for action: String in ["move_left", "move_right", "jump", "use_gift", "speak"]:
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


func _touch_the_block() -> void:
	Input.action_press("move_right")
	var taken := func() -> bool: return not Gifts.has(Gifts.Gift.CALM_STORM)
	await wait_until(taken, 5.0)
	_release()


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
	if from == "hub" and to == "climb":
		return 240.0
	if from in ["gift", "end"] or to == "start":
		return -100.0
	return 1000.0
