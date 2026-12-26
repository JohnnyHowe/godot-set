class_name Set
## Simple set implementation: unordered collection of unique objects.

signal changed

var _values := {}


func _init(items = []) -> void:
	if items is Set:
		add_list(items.get_all_values())
	if items is Array:
		add_list(items)


## Returns true when any item in array is added.
## So, only false if all items already in the set
func add_list(items: Array) -> bool:
	var any_change_made := false
	for item in items:
		if _add_without_changed_signal_call(item):
			any_change_made = true
	if any_change_made:
		changed.emit()
	return any_change_made


## Returns true when item is added.
## False when it is already present in set.
func add(item) -> bool:
	var added := _add_without_changed_signal_call(item)
	if added:
		changed.emit()
	return added


## Returns true when item is added.
## False when it is already present in set.
func _add_without_changed_signal_call(item) -> bool:
	var key := _get_key(item)
	if _values.has(key):
		return false
	_values[key] = item
	return true


## Returns true when item is erased.
## False if it was not in set to begin with.
func erase(item) -> bool:
	var erased := _values.erase(_get_key(item))
	if erased:
		changed.emit()
	return erased


func has(item) -> bool:
	return _values.has(_get_key(item))


func clear() -> void:
	changed.emit()
	_values.clear()


func size() -> int:
	return _values.size()


func get_all_values() -> Array:
	return _values.values()


func _get_key(item) -> String:
	return str(item)


func union(other: Set) -> Set:
	return Set.new(get_all_values() + other.get_all_values())


## Get all the values in self, minus any in other
func difference(other: Set, equals_override := EqualsOverride.equals_operator) -> Set:
	return Set.new(ArrayUtility.ArraySetOperations.difference(get_all_values(), other.get_all_values(), equals_override))


func intersection(other: Set) -> Set:
	return Set.new(get_all_values().filter(func(item): return other.has(item)))


func equals(other: Set) -> bool:
	return ArrayUtility.ArraySorting.sorted(get_all_values()) == ArrayUtility.ArraySorting.sorted(other.get_all_values())


func _to_string() -> String:
	return "Set(%s)" % [get_all_values()]


func duplicate() -> Set:
	return Set.new(get_all_values())


func is_empty() -> bool:
	return _values.is_empty()
