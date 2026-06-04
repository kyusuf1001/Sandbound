extends VBoxContainer


const MIN_AMOUNT: int = 0
const MAX_AMOUNT: int = 99


@export var item: Item


@onready var _item_label: Label = $TopBar/ItemLabel
@onready var _amount_label: Label = $TopBar/Amt/Number
@onready var _cost_label: Label = $CostLabel
@onready var _buy_btn: TextureButton = $TopBar/BuyButton
@onready var _up_btn: TextureButton = $TopBar/Amt/Up
@onready var _down_btn: TextureButton = $TopBar/Amt/Down


var _amount: int = 0


func _ready() -> void:
	_buy_btn.pressed.connect(_on_buy)
	_up_btn.pressed.connect(_inc)
	_down_btn.pressed.connect(_dec)
	if item == null:
		_item_label.text = "(no item)"
		_amount_label.text = "0"
		_cost_label.text = ""
		return
	_item_label.text = item.display_name
	_refresh()


func _inc() -> void:
	if _amount >= MAX_AMOUNT:
		return
	_amount += 1
	_refresh()


func _dec() -> void:
	if _amount <= MIN_AMOUNT:
		return
	_amount -= 1
	_refresh()


func _refresh() -> void:
	_amount_label.text = str(_amount)
	_cost_label.text = "Cost: " + str(item.base_price * _amount)


func _on_buy() -> void:
	if item != null and _amount > 0:
		var total: int = item.base_price * _amount
		if Inventory.can_add(item, _amount) and Gold.try_spend(total):
			Inventory.add(item, _amount)
	_amount = 0
	_refresh()
