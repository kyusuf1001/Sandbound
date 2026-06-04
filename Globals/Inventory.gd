extends Node


signal changed


var slot_capacity: int = 4
var weight_capacity: int = 20


var _items: Dictionary = {}


func can_add(item: Item, qty: int) -> bool:
	if item == null or qty <= 0:
		return false
	if not _items.has(item) and _items.size() >= slot_capacity:
		return false
	var added_weight: int = item.weight * qty
	return current_weight() + added_weight <= weight_capacity


func add(item: Item, qty: int) -> bool:
	if not can_add(item, qty):
		return false
	if _items.has(item):
		_items[item] += qty
	else:
		_items[item] = qty
	changed.emit()
	return true


func remove(item: Item, qty: int) -> bool:
	if not _items.has(item) or _items[item] < qty:
		return false
	_items[item] -= qty
	if _items[item] <= 0:
		_items.erase(item)
	changed.emit()
	return true


func current_weight() -> int:
	var total: int = 0
	for it in _items.keys():
		total += it.weight * _items[it]
	return total


func slots_used() -> int:
	return _items.size()


func items_view() -> Dictionary:
	return _items
