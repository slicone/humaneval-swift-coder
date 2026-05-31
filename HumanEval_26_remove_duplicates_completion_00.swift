
/// From an array of integers, remove all elements that occur more than once.
/// Keep order of elements left the same as in the input.
/// >>> remove_duplicates(numbers: [1, 2, 3, 2, 4])
/// [1, 3, 4]
func remove_duplicates(numbers: [Int]) -> [Int] {

    var seen = Set<Int>()
    var result = [Int]()
    
    for num in numbers {
        if !seen.contains(num) {
            seen.insert(num)
            result.append(num)
        }
    }
    
    return result
}