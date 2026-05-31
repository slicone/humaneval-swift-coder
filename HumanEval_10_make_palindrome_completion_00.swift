
/// Find the shortest palindrome that begins with a supplied string.
/// Algorithm idea is simple:
/// - Find the longest postfix of supplied string that is a palindrome.
/// - Append to the end of the string reverse of a string prefix that comes before the palindromic suffix.
/// >>> make_palindrome(string: "")
/// ""
/// >>> make_palindrome(string: "cat")
/// "catac"
/// >>> make_palindrome(string: "cata")
/// "catac"
func make_palindrome(string: String) -> String {

    let reversedString = String(string.reversed())
    
    for i in 0..<string.count {
        if string.hasPrefix(reversedString.prefix(string.count - i)) {
            return string + reversedString.suffix(i)
        }
    }
    
    return string
}