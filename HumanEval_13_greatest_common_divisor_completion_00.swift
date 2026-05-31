
/// Return a greatest common divisor of two integers a and b
/// >>> greatest_common_divisor(a: 3, b: 5)
/// 1
/// >>> greatest_common_divisor(a: 25, b: 15)
/// 5
func greatest_common_divisor(a: Int, b: Int) -> Int {

    if b == 0 {
        return a
    }
    return greatest_common_divisor(a: b, b: a % b)
}