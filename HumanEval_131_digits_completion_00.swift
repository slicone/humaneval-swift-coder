
/// Given a positive integer n, return the product of the odd digits.
/// Return 0 if all digits are even.
/// For example:
/// >>> digits(n: 1)
/// 1
/// >>> digits(n: 4)
/// 0
/// >>> digits(n: 235)
/// 15
func digits(n: Int) -> Int {
 
    var result = 1
    let digits = String(n).map { $0.wholeNumberValue! }
    
    for digit in digits {
        if digit % 2 != 0 {
            result *= digit
        }
    }
    
    return result == 1 ? 1 : 0
}