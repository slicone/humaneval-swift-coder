
/// Insert a number 'delimeter' between every two consecutive elements of input array `numbers'
/// >>> intersperse(numbers: [] as [Int], delimeter: 4)
/// [] as [Int]
/// >>> intersperse(numbers: [1, 2, 3], delimeter: 4)
/// [1, 4, 2, 4, 3]
func intersperse(numbers: [Int], delimeter: Int) -> [Int] {

    var result = numbers
    
    for i in 0..<result.count - 1 {
        result.insert(delimeter, at: i + 1)
    }
    
    return result
}