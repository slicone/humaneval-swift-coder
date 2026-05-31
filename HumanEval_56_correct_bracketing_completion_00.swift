
/// brackets is a string of "<" and ">".
/// return true if every opening bracket has a corresponding closing bracket.
/// >>> correct_bracketing(brackets: "<")
/// false
/// >>> correct_bracketing(brackets: "<>")
/// true
/// >>> correct_bracketing(brackets: "<<><>>")
/// true
/// >>> correct_bracketing(brackets: "><<>")
/// false
func correct_bracketing(brackets: String) -> Bool {

    var stack = [Character]()
    
    for char in brackets {
        if char == "<" {
            stack.append(char)
        } else if char == ">" {
            if stack.isEmpty || stack.popLast() != "<" {
                return false
            }
        }
    }
    
    return stack.isEmpty
}