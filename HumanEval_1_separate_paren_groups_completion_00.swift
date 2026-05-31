
/// Input to this function is a string containing multiple groups of nested parentheses. Your goal is to
/// separate those group into separate strings and return the array of those.
/// Separate groups are balanced (each open brace is properly closed) and not nested within each other
/// Ignore any spaces in the input string.
/// >>> separate_paren_groups(paren_string: "( ) (( )) (( )( ))")
/// ["()", "(())", "(()())"]
func separate_paren_groups(paren_string: String) -> [String] {

    let cleanedString = paren_string.replacingOccurrences(of: " ", with: "")
    var result = [String]()
    var currentGroup = ""
    
    for char in cleanedString {
        if char == "(" {
            currentGroup += char
        } else if char == ")" {
            currentGroup += char
            if currentGroup.count > 1 && !currentGroup.contains("(") {
                result.append(currentGroup)
                currentGroup = ""
            }
        }
    }
    
    return result
}