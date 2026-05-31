
/// The FibFib number sequence is a sequence similar to the Fibbonacci sequnece that's defined as follows:
/// fibfib(0) == 0
/// fibfib(1) == 0
/// fibfib(2) == 1
/// fibfib(n) == fibfib(n-1) + fibfib(n-2) + fibfib(n-3).
/// Please write a function to efficiently compute the n-th element of the fibfib number sequence.
/// >>> fibfib(n: 1)
/// 0
/// >>> fibfib(n: 5)
/// 4
/// >>> fibfib(n: 8)
/// 24
func fibfib(n: Int) -> Int {
    
    if n <= 1 {
        return 0
    } else if n == 2 {
        return 1
    }
    
    var a = 0, b = 0, c = 1, d = 0
    for _ in 3...n {
        d = a + b + c
        a = b
        b = c
        c = d
    }
    return d
}