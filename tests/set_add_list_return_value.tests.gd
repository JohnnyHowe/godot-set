func test_add_list_returns_true_when_any_item_was_added() -> TestCaseResult:
	var item := Set.new([1])

	var actual := item.add_list([1, 2, 3])

	return TestCaseResult.from_equals(true, actual)


func test_add_list_returns_false_when_all_items_already_exist() -> TestCaseResult:
	var item := Set.new([1, 2, 3])

	var actual := item.add_list([1, 2, 3])

	return TestCaseResult.from_equals(false, actual)
