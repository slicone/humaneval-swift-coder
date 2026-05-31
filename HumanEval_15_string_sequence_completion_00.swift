
/// Return a string containing space-delimited numbers starting from 0 upto n inclusive.
/// >>> string_sequence(n: 0)
/// "0"
/// >>> string_sequence(n: 5)
/// "0 1 2 3 4 5"
func string_sequence(n: Int) -> String {

    return (0..<n).map(String.init).joined(separator: " ")
}