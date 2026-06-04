extends CharacterBody2D


const SPEED: int = 45


@onready var sprite: AnimatedSprite2D = $AnimatedSprite


var facing: String = "down"
var is_interacting: bool = false
var movement_locked: bool = false


func _ready() -> void:
	sprite.animation_finished.connect(_on_animation_finished)


func _physics_process(_delta: float) -> void:
	if is_interacting or movement_locked:
		velocity = Vector2.ZERO
		move_and_slide()
		return

	if Input.is_action_just_pressed("interact"):
		_start_interact()
		velocity = Vector2.ZERO
		move_and_slide()
		return

	var dir := Vector2(
		Input.get_action_strength("right") - Input.get_action_strength("left"),
		Input.get_action_strength("down") - Input.get_action_strength("up")
	)
	if dir != Vector2.ZERO:
		dir = dir.normalized()

	velocity = dir * SPEED
	move_and_slide()

	_update_facing(dir)
	_update_animation(dir)


func _update_facing(dir: Vector2) -> void:
	if dir == Vector2.ZERO:
		return
	if abs(dir.x) >= abs(dir.y):
		facing = "right" if dir.x > 0 else "left"
	else:
		facing = "down" if dir.y > 0 else "up"


func _update_animation(dir: Vector2) -> void:
	var anim_dir: String = facing
	var flip: bool = false
	if facing == "left":
		anim_dir = "right"
		flip = true
	sprite.flip_h = flip
	if dir == Vector2.ZERO:
		sprite.play("idle_" + anim_dir)
	else:
		sprite.play("walk_" + anim_dir)


func _start_interact() -> void:
	is_interacting = true
	var anim_dir: String = facing
	var flip: bool = false
	if facing == "left":
		anim_dir = "right"
		flip = true
	sprite.flip_h = flip
	sprite.play("interact_" + anim_dir)


func _on_animation_finished() -> void:
	if sprite.animation.begins_with("interact_"):
		is_interacting = false
