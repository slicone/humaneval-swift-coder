
/// This function takes an array l and returns an array l' such that
/// l' is identical to l in the indicies that are not divisible by three, while its values at the indicies that are divisible by three are equal
/// to the values of the corresponding indicies of l, but sorted.
/// >>> sort_third(l: [1, 2, 3])
/// [1, 2, 3]
/// >>> sort_third(l: [5, 6, 3, 4, 8, 9, 2])
/// [2, 6, 3, 4, 8, 9, 5]
func sort_third(l: [Int]) -> [Int] {

    var result = l
    let indicesToSort = l.indices.filter { $0 % 3 == 0 }
    
    for index in indicesToSort {
        result[index] = l[index].sorted()
    }
    
    return result
}