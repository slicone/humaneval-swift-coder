
/// Input are two strings a and b consisting only of 1s and 0s.
/// Perform binary XOR on these inputs and return result also as a string.
/// >>> string_xor(a: "010", b: "110")
/// "100"
func string_xor(a: String, b: String) -> String {

    let xorResult = a.zip(b).map { $0.0 ^ $0.1 }.reduce("") { $0 + String($1) }
    return xorResult
}