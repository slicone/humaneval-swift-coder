
/// For a given array of input numbers, calculate Mean Absolute Deviation
/// around the mean of this dataset.
/// Mean Absolute Deviation is the average absolute difference between each
/// element and a centerpoint (mean in this case):
/// MAD = average | x - x_mean |
/// >>> mean_absolute_deviation(numbers: [1.0, 2.0, 3.0, 4.0])
/// 1.0
func mean_absolute_deviation(numbers: [Double]) -> Double {

    let mean = numbers.reduce(0) { $0 + $1 } / Double(numbers.count)
    return numbers.map { abs($0 - mean) }.reduce(0) { $0 + $1 } / Double(numbers.count)
}