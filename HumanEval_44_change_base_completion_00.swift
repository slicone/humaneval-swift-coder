
/// Change numerical base of input number x to base.
/// return string representation after the conversion.
/// base numbers are less than 10.
/// >>> change_base(x: 8, base: 3)
/// "22"
/// >>> change_base(x: 8, base: 2)
/// "1000"
/// >>> change_base(x: 7, base: 2)
/// "111"
func change_base(x: Int, base: Int) -> String {

    var result = ""
    while x > 0 {
        let remainder = x % base
        result = "\(remainder)\(result)"
        x /= base
    }
    return result.isEmpty ? "0" : result
}