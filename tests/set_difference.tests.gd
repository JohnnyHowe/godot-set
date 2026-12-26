func test_empty_sets_give_empty() -> TestCaseResult:
	var item1 = Set.new()
	var item2 = Set.new()
	return TestCaseResult.from_equals([], item1.difference(item2).get_all_values())


func test_no_overlap_gives_no_change() -> TestCaseResult:
	var item1 = Set.new([0, 1, 2, 3])
	var item2 = Set.new([4, 5, 6, 7])
	return TestCaseResult.from_equals([0, 1, 2, 3], ArrayUtility.ArraySorting.sorted(item1.difference(item2).get_all_values()))


func test_some_overlap() -> TestCaseResult:
	var item1 = Set.new([0, 1, 2, 3])
	var item2 = Set.new([0, 3])
	return TestCaseResult.from_equals([1, 2], ArrayUtility.ArraySorting.sorted(item1.difference(item2).get_all_values()))
