
/// Return array of all prefixes from shortest to longest of the input string
/// >>> all_prefixes(string: "abc")
/// ["a", "ab", "abc"]
func all_prefixes(string: String) -> [String] {

    var prefixes = [String]()
    for i in 0..<string.count {
        prefixes.append(string.prefix(i + 1))
    }
    return prefixes
}