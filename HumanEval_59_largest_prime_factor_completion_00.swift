
/// Return the largest prime factor of n. Assume n > 1 and is not a prime.
/// >>> largest_prime_factor(n: 13195)
/// 29
/// >>> largest_prime_factor(n: 2048)
/// 2
func largest_prime_factor(n: Int) -> Int {

    var largestFactor = 1
    // Divide n by 2 to remove all even factors
    while n % 2 == 0 {
        largestFactor = 2
        n /= 2
    }
    // n must be odd at this point, so we can skip one element (Note i = i + 2)
    for i in stride(from: 3, through: sqrt(Double(n)), by: 2) {
        // While i divides n, update largestFactor and divide n
        while n % i == 0 {
            largestFactor = i
            n /= i
        }
    }
    // This condition is to handle the case when n is a prime number greater than 2
    if n > 2 {
        largestFactor = n
    }
    return largestFactor
}