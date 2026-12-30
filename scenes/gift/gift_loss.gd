extends Area2D

@export var gift: Gifts.Gift = Gifts.Gift.CALM_STORM
@export var transfer_time: float = 1.0

@onready var _body: ColorRect = $Body


func _ready() -> void:
	if MetSys.register_storable_object(self, _body.show):
		return
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	if body is Player and Gifts.has(gift):
		MetSys.store_object(self)
		_take_from(body as Player)


func _take_from(player: Player) -> void:
	player.set_physics_process(false)
	Gifts.remove(gift)
	await _fill_from(player.body.get_global_rect())
	player.set_physics_process(true)
	get_tree().call_group("winds", "blow")


func _fill_from(start: Rect2) -> void:
	var filled: Rect2 = _body.get_global_rect()
	var tween: Tween = create_tween().set_parallel().set_trans(Tween.TRANS_SINE)
	tween.tween_property(_body, "global_position", filled.position, transfer_time)
	tween.tween_property(_body, "size", filled.size, transfer_time)
	_body.global_position = start.position
	_body.size = start.size
	_body.show()
	await tween.finished
