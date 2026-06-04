extends Node


signal changed


var amount: int = 50


func add(qty: int) -> void:
	if qty == 0:
		return
	amount += qty
	changed.emit()


func try_spend(qty: int) -> bool:
	if qty < 0:
		return false
	if amount < qty:
		return false
	amount -= qty
	changed.emit()
	return true
