extends GutTest

const ROOMS: Array[String] = ["start", "hub", "climb", "gift", "end"]


func before_each() -> void:
	MetSys.reset_state()
	MetSys.set_save_data()


func after_each() -> void:
	World.state = World.State.BEFORE


func test_setting_the_same_state_changes_once() -> void:
	watch_signals(World)
	World.state = World.State.AFTER
	World.state = World.State.AFTER
	assert_signal_emit_count(World, "changed", 1)


func test_rooms_keep_only_the_current_state() -> void:
	for state: World.State in [World.State.BEFORE, World.State.AFTER]:
		World.state = state
		for room: String in ROOMS:
			var scene: Node2D = load("res://scenes/rooms/%s.tscn" % room).instantiate()
			add_child_autofree(scene)
			await wait_physics_frames(2)
			var before: bool = state == World.State.BEFORE
			assert_eq(scene.has_node("Before"), before, "%s before" % room)
			assert_eq(scene.has_node("After"), not before, "%s after" % room)
