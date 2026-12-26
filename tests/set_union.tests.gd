func test_empty_sets_give_empty() -> TestCaseResult:
	var item1 = Set.new()
	var item2 = Set.new()
	return TestCaseResult.from_equals([], item1.union(item2).get_all_values())


func test_combining_with_empty_set() -> TestCaseResult:
	var item1 = Set.new([0])
	var item2 = Set.new()
	return TestCaseResult.from_equals([0], item1.union(item2).get_all_values())


func test_non_empty_sets_no_overlap() -> TestCaseResult:
	var item1 = Set.new([0, 1, 2])
	var item2 = Set.new([3, 4])
	return TestCaseResult.from_equals([0, 1, 2, 3, 4], ArrayUtility.ArraySorting.sorted(item1.union(item2).get_all_values()))


func test_non_empty_sets_with_overlap() -> TestCaseResult:
	var item1 = Set.new([0, 1, 2])
	var item2 = Set.new([1, 3, 4])
	return TestCaseResult.from_equals([0, 1, 2, 3, 4], ArrayUtility.ArraySorting.sorted(item1.union(item2).get_all_values()))
