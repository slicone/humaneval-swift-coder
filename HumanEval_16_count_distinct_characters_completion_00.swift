
/// Given a string, find out how many distinct characters (regardless of case) does it consist of
/// >>> count_distinct_characters(string: "xyzXYZ")
/// 3
/// >>> count_distinct_characters(string: "Jerry")
/// 4
func count_distinct_characters(string: String) -> Int {

    let lowercasedString = string.lowercased()
    var characterSet = Set<Character>()
    
    for char in lowercasedString {
        if !characterSet.contains(char) {
            characterSet.insert(char)
        }
    }
    
    return characterSet.count
}