func test_erase_returns_true_when_item_was_removed() -> TestCaseResult:
	var item := Set.new([1])

	var actual := item.erase(1)

	return TestCaseResult.from_equals(true, actual)


func test_erase_returns_false_when_item_was_not_present() -> TestCaseResult:
	var item := Set.new([1])

	var actual := item.erase(2)

	return TestCaseResult.from_equals(false, actual)
