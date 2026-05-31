
/// Create a function that takes a string as input which contains only square brackets.
/// The function should return true if and only if there is a valid subsequence of brackets 
/// where at least one bracket in the subsequence is nested.
/// >>> is_nested(string: "[[]]")
/// true
/// >>> is_nested(string: "[]]]]]]][[[[[]")
/// false
/// >>> is_nested(string: "[][]")
/// false
/// >>> is_nested(string: "[]")
/// false
/// >>> is_nested(string: "[[][]]")
/// true
/// >>> is_nested(string: "[[]][[")
/// true
func is_nested(string: String) -> Bool {

    var balance = 0
    var hasNested = false
    
    for char in string {
        switch char {
        case "[":
            balance += 1
            if balance > 1 && !hasNested {
                hasNested = true
            }
            break
        case "]":
            balance -= 1
            if balance < 0 {
                return false // More closing brackets than opening ones
            }
            break
        default:
            break
        }
    }
    
    return hasNested && balance == 0 // All brackets are balanced and at least one is nested
}