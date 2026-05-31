
/// From a given array of integers, generate an array of rolling maximum element found until given moment
/// in the sequence.
/// >>> rolling_max(numbers: [1, 2, 3, 2, 3, 4, 2])
/// [1, 2, 3, 3, 3, 4, 4]
func rolling_max(numbers: [Int]) -> [Int] {

    var max = numbers[0]
    var result = [max]

    for num in numbers.dropFirst() {
        if num > max {
            max = num
        }
        result.append(max)
    }

    return result
}