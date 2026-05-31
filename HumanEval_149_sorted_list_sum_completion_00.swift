
/// Write a function that accepts an array of strings as a parameter,
/// deletes the strings that have odd lengths from it,
/// and returns the resulted array with a sorted order,
/// The array is always an array of strings and never an array of numbers,
/// and it may contain duplicates.
/// The order of the array should be ascending by length of each word, and you
/// should return the array sorted by that rule.
/// If two words have the same length, sort the array alphabetically.
/// The function should return an array of strings in sorted order.
/// You may assume that all words will have the same length.
/// For example:
/// >>> sorted_list_sum(lst: ["aa", "a", "aaa"])
/// ["aa"]
/// >>> sorted_list_sum(lst: ["ab", "a", "aaa", "cd"])
/// ["ab", "cd"]
func sorted_list_sum(lst: [String]) -> [String] {

    // Filter out strings with odd lengths
    let evenLengthStrings = lst.filter { $0.count % 2 == 0 }
    
    // Sort the filtered list by length, then alphabetically
    let sortedList = evenLengthStrings.sorted {
        if $0.count == $1.count {
            return $0 < $1
        } else {
            return $0.count < $1.count
        }
    }
    
    return sortedList
}