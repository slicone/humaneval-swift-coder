
/// Implement the function f that takes n as a parameter,
/// and returns an array of size n, such that the value of the element at index i is the factorial of i if i is even
/// or the sum of numbers from 1 to i otherwise.
/// i starts from 1.
/// the factorial of i is the multiplication of the numbers from 1 to i (1 * 2 * ... * i).
/// Example:
/// >>> f(n: 5)
/// [1, 2, 6, 24, 15]
func f(n: Int) -> [Int] {
 
    var result = [Int]()
    
    for i in 1...n {
        if i % 2 == 0 {
            result.append(i.factorial())
        } else {
            result.append((1...i).reduce(0, +))
        }
    }
    
    return result
}