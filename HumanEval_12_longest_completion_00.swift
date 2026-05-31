
/// Out of array of strings, return the longest one. Return the first one in case of multiple
/// strings of the same length. Return nil in case the input array is empty.
/// >>> longest(strings: [] as [String])
/// nil
/// >>> longest(strings: ["a", "b", "c"])
/// "a"
/// >>> longest(strings: ["a", "bb", "ccc"])
/// "ccc"
func longest(strings: [String]) -> String? {

    if strings.isEmpty {
        return nil
    }
    
    var maxLength = 0
    var longestString: String?
    
    for string in strings {
        if string.count > maxLength {
            maxLength = string.count
            longestString = string
        }
    }
    
    return longestString
}