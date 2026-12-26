func test_emptySets_resultsIn_emptySet() -> TestCaseResult:
	var set1 := Set.new()
	var set2 := Set.new()
	var expected := Set.new()
	return TestCaseResult.from_equals(set1.intersection(set2), expected, "", EqualsOverride.equals_method)


func test_singleSameItemInBothSets_resultsIn_setWithSingleItem() -> TestCaseResult:
	var item = "test_value"
	var set1 := Set.new([item])
	var set2 := Set.new([item])
	var expected := Set.new([item])
	return TestCaseResult.from_equals(set1.intersection(set2), expected, "", EqualsOverride.equals_method)


func test_singleDifferentItemInBothSets_resultsIn_emptySet() -> TestCaseResult:
	var set1 := Set.new([0])
	var set2 := Set.new([1])
	var expected := Set.new()
	return TestCaseResult.from_equals(set1.intersection(set2), expected, "", EqualsOverride.equals_method)
