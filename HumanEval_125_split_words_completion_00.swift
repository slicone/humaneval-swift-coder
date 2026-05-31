
extension Int: Error {}
        
/// Given a string of words, return an array of words split on whitespace, if no whitespaces exists in the text you
/// should split on commas ',' if no commas exists you should return the number of lower-case letters with odd order in the
/// alphabet, ord('a') = 0, ord('b') = 1, ... ord('z') = 25
/// Examples
/// >>> split_words(txt: "Hello world!")
/// .success(["Hello", "world!"])
/// >>> split_words(txt: "Hello,world!")
/// .success(["Hello", "world!"])
/// >>> split_words(txt: "abcdef")
/// .failure(3)
func split_words(txt: String) -> Result<[String], Int> {

    guard !txt.isEmpty else {
        return .failure(0)
    }
    
    let words = txt.components(separatedBy: CharacterSet.whitespacesAndNewlines)
    if words.count > 1 {
        return .success(words)
    } else if words.first?.contains(",") ?? false {
        let commaWords = words.first!.components(separatedBy: ",")
        return .success(commaWords)
    } else {
        var count = 0
        for char in txt.lowercased() where char.isLetter {
            let index = Int(char.asciiValue!) - Int("a".asciiValue!)
            if index % 2 == 1 {
                count += 1
            }
        }
        return .failure(count)
    }
}