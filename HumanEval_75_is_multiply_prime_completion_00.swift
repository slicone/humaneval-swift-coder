
/// Write a function that returns true if the given number is the multiplication of 3 prime numbers
/// and false otherwise.
/// Knowing that (a) is less then 100. 
/// Example:
/// >>> is_multiply_prime(a: 30)
/// true
/// 30 = 2 * 3 * 5
func is_multiply_prime(a: Int) -> Bool {
    
    var count = 0
    for i in 2...a {
        if a % i == 0 {
            count += 1
            if count > 3 {
                return false
            }
        }
    }
    return count == 3
}