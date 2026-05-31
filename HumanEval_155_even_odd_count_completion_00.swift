
/// Given an integer. return a tuple that has the number of even and odd digits respectively.
/// Example:
/// >>> even_odd_count(num: -12)
/// (1, 1)
/// >>> even_odd_count(num: 123)
/// (1, 2)
func even_odd_count(num: Int) -> (Int, Int) {

    let digits = String(abs(num)).map { $0 }
    var evenCount = 0
    var oddCount = 0
    
    for digit in digits {
        if Int(digit) % 2 == 0 {
            evenCount += 1
        } else {
            oddCount += 1
        }
    }
    
    return (evenCount, oddCount)
}