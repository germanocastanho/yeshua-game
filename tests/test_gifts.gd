extends GutTest

const CALM_STORM: Gifts.Gift = Gifts.Gift.CALM_STORM


func after_each() -> void:
	Gifts.remove(CALM_STORM)


func test_starts_without_gifts() -> void:
	assert_false(Gifts.has(CALM_STORM))


func test_add_twice_changes_once() -> void:
	watch_signals(Gifts)
	Gifts.add(CALM_STORM)
	Gifts.add(CALM_STORM)
	assert_true(Gifts.has(CALM_STORM))
	assert_signal_emit_count(Gifts, "changed", 1)


func test_remove() -> void:
	Gifts.add(CALM_STORM)
	Gifts.remove(CALM_STORM)
	assert_false(Gifts.has(CALM_STORM))
