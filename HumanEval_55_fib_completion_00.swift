
/// Return n-th Fibonacci number.
/// >>> fib(n: 10)
/// 55
/// >>> fib(n: 1)
/// 1
/// >>> fib(n: 8)
/// 21
func fib(n: Int) -> Int {
 
    if n == 0 {
        return 0
    }
    
    var a = 0
    var b = 1
    
    for _ in 1..<n {
        let temp = b
        b += a
        a = temp
    }
    
    return b
}