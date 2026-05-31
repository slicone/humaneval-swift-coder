
/// Given a non-empty array of integers lst. add the even elements that are at odd indices..
/// Examples:
/// >>> add(lst: [4, 2, 6, 7])
/// 2
func add(lst: [Int]) -> Int {
 
    var sum = 0
    for (i, num) in lst.enumerated() {
        if i % 2 == 1 && num % 2 == 0 {
            sum += num
        }
    }
    return sum
}