
/// Create a function that returns true if the last character
/// of a given string is an alphabetical character and is not
/// a part of a word, and false otherwise.
/// Note: "word" is a group of characters separated by space.
/// Examples:
/// >>> check_if_last_char_is_a_letter(txt: "apple pie")
/// false
/// >>> check_if_last_char_is_a_letter(txt: "apple pi e")
/// true
/// >>> check_if_last_char_is_a_letter(txt: "apple pi e ")
/// false
/// >>> check_if_last_char_is_a_letter(txt: "")
/// false
func check_if_last_char_is_a_letter(txt: String) -> Bool {

    guard !txt.isEmpty else {
        return false
    }
    
    let trimmedText = txt.trimmingCharacters(in: .whitespaces)
    let lastCharacter = trimmedText.last!
    
    if lastCharacter.isLetter && trimmedText.count > 1 {
        for char in trimmedText.dropLast() {
            if char.isLetter {
                return false
            }
        }
        return true
    } else {
        return false
    }
}