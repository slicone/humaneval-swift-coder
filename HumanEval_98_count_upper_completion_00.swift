
/// Given a string s, count the number of uppercase vowels in even indices.
/// For example:
/// >>> count_upper(s: "aBCdEf")
/// 1
/// >>> count_upper(s: "abcdefg")
/// 0
/// >>> count_upper(s: "dBBE")
/// 0
func count_upper(s: String) -> Int {

    let vowels = Set(["A", "E", "I", "O", "U"])
    var count = 0
    
    for (index, char) in s.enumerated() {
        if index % 2 == 0 && vowels.contains(char) {
            count += 1
        }
    }
    
    return count
}