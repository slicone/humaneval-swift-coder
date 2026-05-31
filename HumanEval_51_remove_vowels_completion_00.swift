
/// remove_vowels is a function that takes string and returns string without vowels.
/// >>> remove_vowels(text: "")
/// ""
/// >>> remove_vowels(text: "abcdef")
/// "bcdf"
/// >>> remove_vowels(text: "aaaaa")
/// ""
/// >>> remove_vowels(text: "aaBAA")
/// "B"
/// >>> remove_vowels(text: "zbcd")
/// "zbcd"
func remove_vowels(text: String) -> String {

    let vowels = Set("aeiouAEIOU")
    return text.filter { !vowels.contains($0) }
}