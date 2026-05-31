
/// You are given a non-empty array of positive integers. Return the greatest integer that is greater than 
/// zero, and has a frequency greater than or equal to the value of the integer itself. 
/// The frequency of an integer is the number of times it appears in the array.
/// If no such a value exist, return -1.
/// Examples:
/// >>> search(lst: [4, 1, 2, 2, 3, 1])
/// 2
/// >>> search(lst: [1, 2, 2, 3, 3, 3, 4, 4, 4])
/// 3
/// >>> search(lst: [5, 5, 4, 4, 4])
/// -1
func search(lst: [Int]) -> Int {

    var freq = [Int: Int]()
    
    for num in lst {
        freq[num, default: 0] += 1
    }
    
    for (num, count) in freq {
        if count >= num && num > 0 {
            return num
        }
    }
    
    return -1
}