extends Node


@onready var _title: Label = $Layer/Panel/MC/VBox/Title


var _player: CharacterBody2D = null


func setup(player: CharacterBody2D, city_name: String) -> void:
	_player = player
	_title.text = city_name + " SHOP"
	if is_instance_valid(_player):
		_player.movement_locked = true


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("interact"):
		_close()


func _close() -> void:
	if is_instance_valid(_player):
		_player.set_deferred("movement_locked", false)
	queue_free()
