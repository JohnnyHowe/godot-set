class SignalRecorder:
	var count := 0

	func _on_changed() -> void:
		count += 1


func test_add_emits_changed_signal() -> TestCaseResult:
	var item := Set.new()
	var recorder := SignalRecorder.new()
	item.changed.connect(recorder._on_changed)

	item.add(1)

	return TestCaseResult.from_equals(1, recorder.count)


func test_add_does_not_emit_changed_signal_when_item_already_exists() -> TestCaseResult:
	var item := Set.new([1])
	var recorder := SignalRecorder.new()
	item.changed.connect(recorder._on_changed)

	item.add(1)

	return TestCaseResult.from_equals(0, recorder.count)


func test_add_list_emits_changed_signal() -> TestCaseResult:
	var item := Set.new()
	var recorder := SignalRecorder.new()
	item.changed.connect(recorder._on_changed)

	item.add_list([1, 2, 3])

	return TestCaseResult.from_equals(1, recorder.count)


func test_add_list_does_not_emit_changed_signal_when_all_items_already_exist() -> TestCaseResult:
	var item := Set.new([1, 2, 3])
	var recorder := SignalRecorder.new()
	item.changed.connect(recorder._on_changed)

	item.add_list([1, 2, 3])

	return TestCaseResult.from_equals(0, recorder.count)


func test_erase_emits_changed_signal() -> TestCaseResult:
	var item := Set.new([1])
	var recorder := SignalRecorder.new()
	item.changed.connect(recorder._on_changed)

	item.erase(1)

	return TestCaseResult.from_equals(1, recorder.count)


func test_erase_does_not_emit_changed_signal_when_item_does_not_exist() -> TestCaseResult:
	var item := Set.new([1])
	var recorder := SignalRecorder.new()
	item.changed.connect(recorder._on_changed)

	item.erase(2)

	return TestCaseResult.from_equals(0, recorder.count)


func test_clear_emits_changed_signal() -> TestCaseResult:
	var item := Set.new([1, 2, 3])
	var recorder := SignalRecorder.new()
	item.changed.connect(recorder._on_changed)

	item.clear()

	return TestCaseResult.from_equals(1, recorder.count)
