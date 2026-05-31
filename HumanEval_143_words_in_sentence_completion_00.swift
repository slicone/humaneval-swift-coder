
/// You are given a string representing a sentence,
/// the sentence contains some words separated by a space,
/// and you have to return a string that contains the words from the original sentence,
/// whose lengths are prime numbers,
/// the order of the words in the new string should be the same as the original one.
/// Example 1:
/// >>> words_in_sentence(sentence: "This is a test")
/// "is"
/// Example 2:
/// >>> words_in_sentence(sentence: "lets go for swimming")
/// "go for"
/// Constraints:
/// * 1 <= len(sentence) <= 100
/// * sentence contains only letters
func words_in_sentence(sentence: String) -> String {

    let primes = [2, 3, 5, 7]
    var result = ""
    
    for word in sentence.split(separator: " ") {
        if primes.contains(word.count) {
            result += word + " "
        }
    }
    
    // Remove trailing space
    if !result.isEmpty {
        result.removeLast()
    }
    
    return result
}