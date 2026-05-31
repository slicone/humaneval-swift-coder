
/// You are given a string s.
/// Your task is to check if the string is hapswift or not.
/// A string is hapswift if its length is at least 3 and every 3 consecutive letters are distinct
/// For example:
/// >>> is_happy(s: "a")
/// false
/// >>> is_happy(s: "aa")
/// false
/// >>> is_happy(s: "abcd")
/// true
/// >>> is_happy(s: "aabb")
/// false
/// >>> is_happy(s: "adb")
/// true
/// >>> is_happy(s: "xyy")
/// false
func is_happy(s: String) -> Bool {

    guard s.count >= 3 else {
        return false
    }
    
    for i in 0..<s.count - 2 {
        let char1 = s[i]
        let char2 = s[i + 1]
        let char3 = s[i + 2]
        
        if char1 == char2 || char1 == char3 || char2 == char3 {
            return false
        }
    }
    
    return true
}