
/// Create a function that returns a tuple (a, b), where 'a' is
/// the largest of negative integers, and 'b' is the smallest
/// of positive integers in an array.
/// If there is no negative or positive integers, return them as nil.
/// Examples:
/// >>> largest_smallest_integers(lst: [2, 4, 1, 3, 5, 7])
/// (nil, 1)
/// >>> largest_smallest_integers(lst: [] as [Int])
/// (nil, nil)
/// >>> largest_smallest_integers(lst: [0])
/// (nil, nil)
func largest_smallest_integers(lst: [Int]) -> (Int?, Int?) {

    var largestNegative: Int? = nil
    var smallestPositive: Int? = nil
    
    for num in lst {
        if num < 0 && (largestNegative == nil || num > largestNegative!) {
            largestNegative = num
        } else if num > 0 && (smallestPositive == nil || num < smallestPositive!) {
            smallestPositive = num
        }
    }
    
    return (largestNegative, smallestPositive)
}