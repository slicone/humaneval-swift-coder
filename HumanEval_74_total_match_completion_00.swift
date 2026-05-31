
/// Write a function that accepts two arrays of strings and returns the array that has 
/// total number of chars in the all strings of the array less than the other array.
/// if the two arrays have the same number of chars, return the first array.
/// Examples
/// >>> total_match(lst1: [] as [String], lst2: [] as [String])
/// [] as [String]
/// >>> total_match(lst1: ["hi", "admin"], lst2: ["hI", "Hi"])
/// ["hI", "Hi"]
/// >>> total_match(lst1: ["hi", "admin"], lst2: ["hi", "hi", "admin", "project"])
/// ["hi", "admin"]
/// >>> total_match(lst1: ["hi", "admin"], lst2: ["hI", "hi", "hi"])
/// ["hI", "hi", "hi"]
/// >>> total_match(lst1: ["4"], lst2: ["1", "2", "3", "4", "5"])
/// ["4"]
func total_match(lst1: [String], lst2: [String]) -> [String] {
    
    let count1 = lst1.reduce(0) { $0 + $1.count }
    let count2 = lst2.reduce(0) { $0 + $1.count }
    
    if count1 < count2 {
        return lst1
    } else if count1 > count2 {
        return lst2
    } else {
        return lst1
    }
}