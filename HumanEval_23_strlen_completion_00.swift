
/// Return length of given string
/// >>> strlen(string: "")
/// 0
/// >>> strlen(string: "abc")
/// 3
func strlen(string: String) -> Int {
 return string.count } 

/// Return the first character in a string
/// >>> first_char(string: "")
/// ""
/// >>> first_char(string: "abc")
/// "a"
func first_char(string: String) -> String { return string.first ?? "" }

/// Return the last character in a string
/// >>> last_char(string: "")
/// ""
/// >>> last_char(string: "abc")
/// "c"
func last_char(string: String) -> String { return string.last ?? "" }

/// Return the substring from start index to end index (exclusive)
/// >>> substring(string: "", start: 0, end: 0)
/// ""
/// >>> substring(string: "abc", start: 1, end: 2)
/// "b"
func substring(string: String, start: Int, end: Int) -> String {
    guard start <= end else { return "" }
    let startIndex = max(0, start)
    let endIndex = min(start + end - 1, string.count - 1)
    return string[startIndex..<endIndex]
}