
/// Given a string s and a natural number n, you have been tasked to implement 
/// a function that returns an array of all words from string s that contain exactly 
/// n consonants, in order these words appear in the string s.
/// If the string s is empty then the function should return an empty array.
/// Note: you may assume the input string contains only letters and spaces.
/// Examples:
/// >>> select_words(s: "Mary had a little lamb", n: 4)
/// ["little"]
/// >>> select_words(s: "Mary had a little lamb", n: 3)
/// ["Mary", "lamb"]
/// >>> select_words(s: "simple white space", n: 2)
/// [] as [String]
/// >>> select_words(s: "Hello world", n: 4)
/// ["world"]
/// >>> select_words(s: "Uncle sam", n: 3)
/// ["Uncle"]
func select_words(s: String, n: Int) -> [String] {

    if s.isEmpty {
        return []
    }
    
    let vowels = Set("aeiouAEIOU")
    var result = [String]()
    
    for word in s.split(separator: " ") {
        let count = word.filter { !vowels.contains($0) }.count
        if count == n {
            result.append(word)
        }
    }
    
    return result
}