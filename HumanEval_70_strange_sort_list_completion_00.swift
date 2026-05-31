
/// Given array of integers, return array in strange order.
/// Strange sorting, is when you start with the minimum value,
/// then maximum of the remaining integers, then minimum and so on.
/// Examples:
/// >>> strange_sort_list(lst: [1, 2, 3, 4])
/// [1, 4, 2, 3]
/// >>> strange_sort_list(lst: [5, 5, 5, 5])
/// [5, 5, 5, 5]
/// >>> strange_sort_list(lst: [] as [Int])
/// [] as [Int]
func strange_sort_list(lst: [Int]) -> [Int] {

    var sortedList = lst.sorted()
    var result = [Int]()
    
    while !sortedList.isEmpty {
        if sortedList.count % 2 == 0 {
            result.append(sortedList.removeFirst())
            result.append(sortedList.removeLast())
        } else {
            result.append(sortedList.removeFirst())
            result.append(sortedList.removeLast())
            result.append(sortedList.removeFirst())
        }
    }
    
    return result
}