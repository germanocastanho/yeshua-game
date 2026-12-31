extends Node

signal changed

enum Gift { CALM_STORM, WORD }

var _active: Array[Gift] = []


func add(gift: Gift) -> void:
	if has(gift):
		return
	_active.append(gift)
	changed.emit()


func remove(gift: Gift) -> void:
	if not has(gift):
		return
	_active.erase(gift)
	changed.emit()


func has(gift: Gift) -> bool:
	return gift in _active
