
/// Given two positive integers a and b, return the even digits between a
/// and b, in ascending order.
/// For example:
/// >>> generate_integers(a: 2, b: 8)
/// [2, 4, 6, 8]
/// >>> generate_integers(a: 8, b: 2)
/// [2, 4, 6, 8]
/// >>> generate_integers(a: 10, b: 14)
/// [] as [Int]
func generate_integers(a: Int, b: Int) -> [Int] {
 
    var result = [Int]()
    
    if a > b {
        let temp = a
        a = b
        b = temp
    }
    
    for i in a...b {
        if i % 2 == 0 {
            result.append(i)
        }
    }
    
    return result
}