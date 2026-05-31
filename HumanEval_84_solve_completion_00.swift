
/// Given a positive integer N, return the total sum of its digits in binary.
/// Example
/// >>> solve(N: 1000)
/// "1"
/// >>> solve(N: 150)
/// "110"
/// >>> solve(N: 147)
/// "1100"
/// Variables:
/// @N integer
/// Constraints: 0 ≤ N ≤ 10000.
/// Output:
/// a string of binary number
func solve(N: Int) -> String {

    let sum = String(N).reduce(0, +)
    return sum.map { String($0) }.joined(separator: "")
}