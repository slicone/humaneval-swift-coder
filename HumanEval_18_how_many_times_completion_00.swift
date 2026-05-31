
/// Find how many times a given substring can be found in the original string. Count overlaping cases.
/// >>> how_many_times(string: "", substring: "a")
/// 0
/// >>> how_many_times(string: "aaa", substring: "a")
/// 3
/// >>> how_many_times(string: "aaaa", substring: "aa")
/// 3
func how_many_times(string: String, substring: String) -> Int {

    var count = 0
    for i in 0..<string.count - substring.count + 1 {
        if string[i..<i+substring.count] == substring {
            count += 1
        }
    }
    return count
}