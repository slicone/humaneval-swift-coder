
/// Given a positive integer n, return the count of the numbers of n-digit
/// positive integers that start or end with 1.
func starts_one_ends(n: Int) -> Int {

    if n == 1 {
        return 1
    }
    return 2 * (10 ^ (n - 2))
}