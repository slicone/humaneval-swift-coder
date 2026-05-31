
/// Given an array of integers nums, find the minimum sum of any non-empty sub-array
/// of nums.
/// Example
/// >>> minSubArraySum(nums: [2, 3, 4, 1, 2, 4])
/// 1
/// >>> minSubArraySum(nums: [-1, -2, -3])
/// -6
func minSubArraySum(nums: [Int]) -> Int {

    var currentMin = nums[0]
    var globalMin = nums[0]

    for num in nums.dropFirst() {
        currentMin = min(num, currentMin + num)
        globalMin = min(globalMin, currentMin)
    }

    return globalMin
}