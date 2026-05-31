
/// For a given string, flip lowercase characters to uppercase and uppercase to lowercase.
/// >>> flip_case(string: "Hello")
/// "hELLO"
func flip_case(string: String) -> String {

    string.map {
        if $0.isLowercase {
            return $0.uppercased()
        } else {
            return $0.lowercased()
        }
    }.joined(separator: "")
}