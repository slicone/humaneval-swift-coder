
/// Given an array of positive integers x. return a sorted array of all 
/// elements that hasn't any even digit.
/// Note: Returned array should be sorted in increasing order.
/// For example:
/// >>> unique_digits(x: [15, 33, 1422, 1])
/// [1, 15, 33]
/// >>> unique_digits(x: [152, 323, 1422, 10])
/// [] as [Int]
func unique_digits(x: [Int]) -> [Int] {

    let filtered = x.filter { String($0).contains(where: { $0.isOdd }) }
    return filtered.sorted()
}