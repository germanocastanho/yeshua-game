extends SceneTree
## Renders the rooms into one image: before on the left, after on the right.
## Usage: xvfb-run -a godot --fixed-fps 60 -s scripts/shots.gd -- /path/to/sheet.png

const GAME: String = "res://scenes/game/game.tscn"
const VIEW: Vector2i = Vector2i(320, 180)
const CELL: Vector2i = Vector2i(324, 184)
const SPOTS: Array[Array] = [
	["start", Vector2(48.0, 144.0)],
	["hub", Vector2(560.0, 144.0)],
	["hub", Vector2(200.0, 144.0)],
	["climb", Vector2(272.0, 32.0)],
	["gift", Vector2(236.0, 320.0)],
	["end", Vector2(200.0, 144.0)],
]


func _init() -> void:
	process_frame.connect(_run, CONNECT_ONE_SHOT)


func _run() -> void:
	var size := Vector2i(CELL.x * 2, CELL.y * SPOTS.size())
	var sheet: Image = Image.create(size.x, size.y, false, Image.FORMAT_RGB8)
	for state: int in 2:
		root.get_node("World").set("state", state)
		for row: int in SPOTS.size():
			var shot: Image = await _shoot(SPOTS[row][0], SPOTS[row][1])
			sheet.blit_rect(
				shot, Rect2i(Vector2i.ZERO, VIEW), CELL * Vector2i(state, row)
			)
	sheet.resize(size.x * 2, size.y * 2, Image.INTERPOLATE_NEAREST)
	sheet.save_png(OS.get_cmdline_user_args()[0])
	quit()


func _shoot(room: String, at: Vector2) -> Image:
	# Not preloaded: autoloads do not exist yet when this script compiles.
	var game: Node2D = (load(GAME) as PackedScene).instantiate()
	game.set("first_room", "res://scenes/rooms/%s.tscn" % room)
	game.get_node("Player").set("position", at)
	root.add_child(game)
	for frame: int in 30:
		await process_frame
	var shot: Image = root.get_texture().get_image()
	shot.convert(Image.FORMAT_RGB8)
	game.free()
	return shot
