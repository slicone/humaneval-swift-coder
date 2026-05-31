
/// Task
/// We are given two strings s and c, you have to deleted all the characters in s that are equal to any character in c
/// then check if the result string is palindrome.
/// A string is called palindrome if it reads the same backward as forward.
/// You should return a tuple containing the result string and true/false for the check.
/// Example
/// >>> reverse_delete(s: "abcde", c: "ae")
/// ("bcd", false)
/// >>> reverse_delete(s: "abcdef", c: "b")
/// ("acdef", false)
/// >>> reverse_delete(s: "abcdedcba", c: "ab")
/// ("cdedc", true)
func reverse_delete(s: String, c: String) -> (String, Bool) {
 
    var result = ""
    
    for char in s {
        if !c.contains(char) {
            result.append(char)
        }
    }
    
    let reversedResult = String(result.reversed())
    
    return (reversedResult == result, reversedResult == reversedResult.reversed())
}