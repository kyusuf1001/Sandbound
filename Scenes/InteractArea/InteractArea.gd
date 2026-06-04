extends Area2D


enum ActionType { INTERACT, SHOP, SHOP2, BLACKSMITH }
enum City { CAIRO, DAMASCUS, BAGHDAD, SAMARKAND, MECCA, MARRAKECH }


const SHOP_BUY: PackedScene = preload("res://Scenes/UI/ShopBuy/ShopBuy.tscn")


@export var action: ActionType = ActionType.INTERACT
@export var city: City = City.CAIRO
@export_multiline var dialog: String = ""


var player_in_range: bool = false
var _player: CharacterBody2D = null
var _open_panel: Node = null


func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)


func _unhandled_input(event: InputEvent) -> void:
	if not player_in_range:
		return
	if is_instance_valid(_open_panel):
		return
	if is_instance_valid(_player) and _player.movement_locked:
		return
	if event.is_action_pressed("interact"):
		_trigger()


func _on_body_entered(body: Node2D) -> void:
	if not body is CharacterBody2D:
		return
	player_in_range = true
	_player = body


func _on_body_exited(body: Node2D) -> void:
	if not body is CharacterBody2D:
		return
	player_in_range = false


func _trigger() -> void:
	var city_name: String = City.keys()[city]
	match action:
		ActionType.INTERACT:
			print("[interact @ ", city_name, "] ", dialog)
		ActionType.SHOP:
			_open_shop_buy(city_name)
		ActionType.SHOP2:
			print("[shop2 @ ", city_name, "] open shop 2")
		ActionType.BLACKSMITH:
			print("[blacksmith @ ", city_name, "] open blacksmith")


func _open_shop_buy(city_name: String) -> void:
	var panel: Node = SHOP_BUY.instantiate()
	_open_panel = panel
	get_tree().current_scene.add_child(panel)
	panel.setup(_player, city_name)
