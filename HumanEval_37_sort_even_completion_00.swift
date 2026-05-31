
/// This function takes an array l and returns an array l' such that
/// l' is identical to l in the odd indicies, while its values at the even indicies are equal
/// to the values of the even indicies of l, but sorted.
/// >>> sort_even(l: [1, 2, 3])
/// [1, 2, 3]
/// >>> sort_even(l: [5, 6, 3, 4])
/// [3, 6, 5, 4]
func sort_even(l: [Int]) -> [Int] {

    let even_indices = l.enumerated().filter { $0.0 % 2 == 0 }.map { $0.element }
    let sorted_even_indices = even_indices.sorted()
    
    var result = l
    for (index, value) in enumerate(sorted_even_indices) {
        result[index * 2] = value
    }
    
    return result
}