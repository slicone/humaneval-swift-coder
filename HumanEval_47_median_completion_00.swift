
/// Return median of elements in the array l.
/// >>> median(l: [3, 1, 2, 4, 5])
/// 3
/// >>> median(l: [-10, 4, 6, 1000, 10, 20])
/// 15.0
func median(l: [Int]) -> Double {

    let sorted = l.sorted()
    let middleIndex = sorted.count / 2
    
    if sorted.count % 2 == 0 {
        return (sorted[middleIndex - 1] + sorted[middleIndex]) / 2.0
    } else {
        return sorted[middleIndex]
    }
}