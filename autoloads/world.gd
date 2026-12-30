extends Node

signal changed

enum State { BEFORE, AFTER }

var state: State = State.BEFORE:
	set(value):
		if value == state:
			return
		state = value
		changed.emit()
