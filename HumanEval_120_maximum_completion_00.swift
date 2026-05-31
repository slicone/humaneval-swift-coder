
/// Given an array arr of integers and a positive integer k, return a sorted array 
/// of length k with the maximum k numbers in arr.
/// Example 1:
/// >>> maximum(arr: [-3, -4, 5], k: 3)
/// [-4, -3, 5]
/// Example 2:
/// >>> maximum(arr: [4, -4, 4], k: 2)
/// [4, 4]
/// Example 3:
/// >>> maximum(arr: [-3, 2, 1, 2, -1, -2, 1], k: 1)
/// [2]
/// Note:
/// 1. The length of the array will be in the range of [1, 1000].
/// 2. The elements in the array will be in the range of [-1000, 1000].
/// 3. 0 <= k <= len(arr)
func maximum(arr: [Int], k: Int) -> [Int] {
    
    var result = Array(repeating: 0, count: k)
    for i in 0..<k {
        result[i] = arr[i]
    }
    for i in k..<arr.count {
        if arr[i] > result[0] {
            result.remove(at: 0)
            result.append(arr[i])
        }
    }
    return result
}