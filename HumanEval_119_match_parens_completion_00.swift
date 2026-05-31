
/// You are given an array of two strings, both strings consist of open
/// parentheses '(' or close parentheses ')' only.
/// Your job is to check if it is possible to concatenate the two strings in
/// some order, that the resulting string will be good.
/// A string S is considered to be good if and only if all parentheses in S
/// are balanced. For example: the string '(())()' is good, while the string
/// '())' is not.
/// Return 'Yes' if there's a way to make a good string, and return 'No' otherwise.
/// Examples:
/// >>> match_parens(lst: ["()(", ")"])
/// "Yes"
/// >>> match_parens(lst: [")", ")"])
/// "No"
func match_parens(lst: [String]) -> String {

    let total = lst.reduce(0) { $0 + ($1.count / 2) }
    if total % 2 != 0 {
        return "No"
    }

    var left = 0
    var right = 0

    for s in lst {
        left += s.count / 2
        right += s.count - (s.count / 2)
    }

    if left == right {
        return "Yes"
    } else {
        return "No"
    }
}