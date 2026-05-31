
/// Given a string representing a space separated lowercase letters, return a dictionary
/// of the letter with the most repetition and containing the corresponding count.
/// If several letters have the same occurrence, return all of them.
/// Example:
/// >>> histogram(test: "a b c")
/// ["a" : 1, "b" : 1, "c" : 1]
/// >>> histogram(test: "a b b a")
/// ["a" : 2, "b" : 2]
/// >>> histogram(test: "a b c a b")
/// ["a" : 2, "b" : 2]
/// >>> histogram(test: "b b b b a")
/// ["b" : 4]
/// >>> histogram(test: "")
/// [:] as [String : Int]
func histogram(test: String) -> [String : Int] {

    var frequencyMap = [Character: Int]()
    let words = test.components(separatedBy: " ")
    
    for word in words {
        if let count = frequencyMap[word] {
            frequencyMap[word] = count + 1
        } else {
            frequencyMap[word] = 1
        }
    }
    
    var maxCount = 0
    for (_, value) in frequencyMap {
        if value > maxCount {
            maxCount = value
        }
    }
    
    var result = [String: Int]()
    for (key, value) in frequencyMap where value == maxCount {
        result[key] = value
    }
    
    return result
}