
/// Given array of numbers (of at least two elements), apply a linear transform to that array,
/// such that the smallest number will become 0 and the largest will become 1
/// >>> rescale_to_unit(numbers: [1.0, 2.0, 3.0, 4.0, 5.0])
/// [0.0, 0.25, 0.5, 0.75, 1.0]
func rescale_to_unit(numbers: [Double]) -> [Double] {

    let minVal = numbers.min() ?? 0.0
    let maxVal = numbers.max() ?? 0.0
    let range = maxVal - minVal
    
    return numbers.map { ($0 - minVal) / range }
}