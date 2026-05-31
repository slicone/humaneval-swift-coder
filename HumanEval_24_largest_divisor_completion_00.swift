
/// For a given number n, find the largest number that divides n evenly, smaller than n
/// >>> largest_divisor(n: 15)
/// 5
func largest_divisor(n: Int) -> Int {

    for i in stride(from: n - 1, to: 0, by: -1) {
        if n % i == 0 {
            return i
        }
    }
    return 1 // If no divisor is found, return 1 (since 1 is always a divisor of any number)
}