
/// You are given a word. Your task is to find the closest vowel that stands between 
/// two consonants from the right side of the word (case sensitive).
/// Vowels in the beginning and ending doesn't count. Return empty string if you didn't
/// find any vowel met the above condition. 
/// You may assume that the given string contains English letter only.
/// Example:
/// >>> get_closest_vowel(word: "yogurt")
/// "u"
/// >>> get_closest_vowel(word: "FULL")
/// "U"
/// >>> get_closest_vowel(word: "quick")
/// ""
/// >>> get_closest_vowel(word: "ab")
/// ""
func get_closest_vowel(word: String) -> String {
    
    let vowels = ["a", "e", "i", "o", "u"]
    var result = ""
    for i in stride(from: word.count - 2, through: 0, by: -1) {
        guard !vowels.contains(word[i]) else { continue }
        guard !vowels.contains(word[i + 1]) else { continue }
        result = word[i]
        break
    }
    return result
}