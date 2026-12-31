class_name Player
extends CharacterBody2D

@export var run_speed: float = 110.0
@export var acceleration: float = 900.0
@export var jump_speed: float = 400.0
@export var gravity: float = 1000.0
@export var plain_color: Color = Color(0.92, 0.92, 0.92)
@export var gifted_color: Color = Color(0.35, 0.85, 0.95)

var wind: Vector2 = Vector2.ZERO

@onready var body: ColorRect = $Body
@onready var camera: Camera2D = $Camera
@onready var light: PointLight2D = $Light
@onready var _word: Word = $Word


func _ready() -> void:
	Gifts.changed.connect(_update_color)
	_update_color()


func _physics_process(delta: float) -> void:
	var direction: float = Input.get_axis("move_left", "move_right")
	var target_speed: float = direction * run_speed + wind.x
	velocity.x = move_toward(velocity.x, target_speed, acceleration * delta)
	if wind.y == 0.0:
		velocity.y += gravity * delta
	else:
		velocity.y = move_toward(velocity.y, wind.y, gravity * delta)
	if is_on_floor() and Input.is_action_just_pressed("jump"):
		velocity.y = -jump_speed
	move_and_slide()

	if direction != 0.0:
		_word.face(signf(direction))
	if Input.is_action_just_pressed("speak") and Gifts.has(Gifts.Gift.WORD):
		_word.speak()
	if Input.is_action_just_pressed("use_gift") and Gifts.has(Gifts.Gift.CALM_STORM):
		get_tree().call_group("winds", "silence")


func _update_color() -> void:
	var gifted: bool = Gifts.has(Gifts.Gift.CALM_STORM)
	body.color = gifted_color if gifted else plain_color
