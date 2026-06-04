extends Control


@onready var inventory: Control = $Inventory
@onready var _gold_label: Label = $MC/Coins/SpinningCoin/Label
@onready var _player: CharacterBody2D = get_parent().get_parent()


func _ready() -> void:
	inventory.visible = false
	Gold.changed.connect(_refresh_gold)
	_refresh_gold()


func _unhandled_input(event: InputEvent) -> void:
	if not event.is_action_pressed("inventory"):
		return
	if not inventory.visible and _player.movement_locked:
		return
	inventory.visible = not inventory.visible
	_player.movement_locked = inventory.visible
	get_viewport().set_input_as_handled()


func _refresh_gold() -> void:
	_gold_label.text = "Gold : " + str(Gold.amount)
