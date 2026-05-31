
/// Return sorted unique common elements for two arrays.
/// >>> common(l1: [1, 4, 3, 34, 653, 2, 5], l2: [5, 7, 1, 5, 9, 653, 121])
/// [1, 5, 653]
/// >>> common(l1: [5, 3, 2, 8], l2: [3, 2])
/// [2, 3]
func common(l1: [Int], l2: [Int]) -> [Int] {

    let set1 = Set(l1)
    let set2 = Set(l2)
    
    return Array(set1.intersection(set2))
}