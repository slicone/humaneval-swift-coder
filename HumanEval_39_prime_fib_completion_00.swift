
/// prime_fib returns n-th number that is a Fibonacci number and it's also prime.
/// >>> prime_fib(n: 1)
/// 2
/// >>> prime_fib(n: 2)
/// 3
/// >>> prime_fib(n: 3)
/// 5
/// >>> prime_fib(n: 4)
/// 13
/// >>> prime_fib(n: 5)
/// 89
func prime_fib(n: Int) -> Int {
 ... }

// Test cases to verify the correctness of the function.
func test_prime_fib() {
    assert(prime_fib(n: 1) == 2, "Test case 1 failed")
    assert(prime_fib(n: 2) == 3, "Test case 2 failed")
    assert(prime_fib(n: 3) == 5, "Test case 3 failed")
    assert(prime_fib(n: 4) == 13, "Test case 4 failed")
    assert(prime_fib(n: 5) == 89, "Test case 5 failed")
}