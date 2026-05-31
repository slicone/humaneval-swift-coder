
/// A simple program which should return the value of x if n is 
/// a prime number and should return the value of y otherwise.
/// Examples:
/// >>> x_or_y(n: 7, x: 34, y: 12)
/// 34
/// >>> x_or_y(n: 15, x: 8, y: 5)
/// 5
func x_or_y(n: Int, x: Int, y: Int) -> Int {
 
    if (n % 2 == 0 || n % 3 == 0) {
        return y
    } else {
        return x
    }
}