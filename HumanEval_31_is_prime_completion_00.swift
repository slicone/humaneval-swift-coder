
/// Return true if a given number is prime, and false otherwise.
/// >>> is_prime(n: 6)
/// false
/// >>> is_prime(n: 101)
/// true
/// >>> is_prime(n: 11)
/// true
/// >>> is_prime(n: 13441)
/// true
/// >>> is_prime(n: 61)
/// true
/// >>> is_prime(n: 4)
/// false
/// >>> is_prime(n: 1)
/// false
func is_prime(n: Int) -> Bool {

    guard n > 1 else { return false }
    
    for i in 2..<n {
        if n % i == 0 {
            return false
        }
    }
    
    return true
}