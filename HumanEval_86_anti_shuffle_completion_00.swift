
/// Write a function that takes a string and returns an ordered version of it.
/// Ordered version of string, is a string where all words (separated by space)
/// are replaced by a new word where all the characters arranged in
/// ascending order based on ascii value.
/// Note: You should keep the order of words and blank spaces in the sentence.
/// For example:
/// >>> anti_shuffle(s: "Hi")
/// "Hi"
/// >>> anti_shuffle(s: "hello")
/// "ehllo"
/// >>> anti_shuffle(s: "Hello World!!!")
/// "Hello !!!Wdlor"
func anti_shuffle(s: String) -> String {

    let words = s.components(separatedBy: " ")
    let sortedWords = words.map { $0.sorted() }
    return sortedWords.joined(separator: " ")
}