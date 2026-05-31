
/// Write a function that accepts an array of strings.
/// The array contains different words. Return the word with maximum number
/// of unique characters. If multiple strings have maximum number of unique
/// characters, return the one which comes first in lexicographical order.
/// >>> find_max(words: ["name", "of", "string"])
/// "string"
/// >>> find_max(words: ["name", "enam", "game"])
/// "enam"
/// >>> find_max(words: ["aaaaaaa", "bb", "cc"])
/// "aaaaaaa"
func find_max(words: [String]) -> String {

    words.max(by: { $0.count > $1.count })!
}