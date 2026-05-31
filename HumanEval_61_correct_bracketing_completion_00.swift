
/// brackets is a string of "(" and ")".
/// return true if every opening bracket has a corresponding closing bracket.
/// >>> correct_bracketing(brackets: "(")
/// false
/// >>> correct_bracketing(brackets: "()")
/// true
/// >>> correct_bracketing(brackets: "(()())")
/// true
/// >>> correct_bracketing(brackets: ")(()")
/// false
func correct_bracketing(brackets: String) -> Bool {

    var balance = 0
    
    for char in brackets {
        if char == "(" {
            balance += 1
        } else if char == ")" {
            balance -= 1
            
            // If balance goes negative, there's a closing bracket without an opening one
            if balance < 0 {
                return false
            }
        }
    }
    
    // True if all opening brackets have a corresponding closing bracket
    return balance == 0
}