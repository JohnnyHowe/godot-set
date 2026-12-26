func test_add_returns_true_when_item_was_added() -> TestCaseResult:
	var item := Set.new()

	var actual := item.add(1)

	return TestCaseResult.from_equals(true, actual)


func test_add_returns_false_when_item_already_exists() -> TestCaseResult:
	var item := Set.new([1])

	var actual := item.add(1)

	return TestCaseResult.from_equals(false, actual)
