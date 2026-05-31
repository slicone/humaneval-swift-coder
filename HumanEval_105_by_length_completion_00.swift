
/// Given an array of integers, sort the integers that are between 1 and 9 inclusive,
/// reverse the resulting array, and then replace each digit by its corresponding name from
/// "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine".
/// For example:
/// >>> by_length(arr: [2, 1, 1, 4, 5, 8, 2, 3])
/// ["Eight", "Five", "Four", "Three", "Two", "Two", "One", "One"]
/// If the array is empty, return an empty array:
/// >>> by_length(arr: [] as [Int])
/// [] as [String]
/// If the array has any strange number ignore it:
/// >>> by_length(arr: [1, -1, 55])
/// ["One"]
func by_length(arr: [Int]) -> [String] {

    let names = ["One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine"]
    var result = arr.filter { $0 >= 1 && $0 <= 9 }.sorted(by: >)
    result.reverse()
    return result.map { names[$0 - 1] }
}