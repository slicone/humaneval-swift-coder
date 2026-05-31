
/// Input to this function is a string represented multiple groups for nested parentheses separated by spaces.
/// For each of the group, output the deepest level of nesting of parentheses.
/// E.g. (()()) has maximum two levels of nesting while ((())) has three.
/// >>> parse_nested_parens(paren_string: "(()()) ((())) () ((())()())")
/// [2, 3, 1, 3]
func parse_nested_parens(paren_string: String) -> [Int] {

    let groups = paren_string.components(separatedBy: " ")
    var results = [Int]()
    
    for group in groups {
        var max_depth = 0
        var current_depth = 0
        
        for char in group {
            if char == "(" {
                current_depth += 1
                if current_depth > max_depth {
                    max_depth = current_depth
                }
            } else if char == ")" {
                current_depth -= 1
            }
        }
        
        results.append(max_depth)
    }
    
    return results
}