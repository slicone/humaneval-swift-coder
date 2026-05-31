
/// Return true is array elements are monotonically increasing or decreasing.
/// >>> monotonic(l: [1, 2, 4, 20])
/// true
/// >>> monotonic(l: [1, 20, 4, 10])
/// false
/// >>> monotonic(l: [4, 1, 0, -10])
/// true
func monotonic(l: [Int]) -> Bool {

    var increasing = true
    var decreasing = true
    
    for i in 0..<l.count-1 {
        if l[i] < l[i+1] {
            decreasing = false
        }
        if l[i] > l[i+1] {
            increasing = false
        }
    }
    
    return increasing || decreasing
}