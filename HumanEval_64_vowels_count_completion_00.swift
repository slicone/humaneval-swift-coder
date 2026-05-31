
/// Write a function vowels_count which takes a string representing
/// a word as input and returns the number of vowels in the string.
/// Vowels in this case are 'a', 'e', 'i', 'o', 'u'. Here, 'y' is also a
/// vowel, but only when it is at the end of the given word.
/// Example:
/// >>> vowels_count(s: "abcde")
/// 2
/// >>> vowels_count(s: "ACEDY")
/// 3
func vowels_count(s: String) -> Int {

    let vowels = Set("aeiouAEIOU")
    var count = 0
    
    for char in s {
        if vowels.contains(char) {
            count += 1
        }
    }
    
    // Check if 'y' is at the end of the word
    if !s.isEmpty && s.last == "y" || s.last == "Y" {
        count += 1
    }
    
    return count
}