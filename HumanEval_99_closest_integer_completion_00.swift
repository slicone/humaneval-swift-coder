
/// Create a function that takes a value (string) representing a number
/// and returns the closest integer to it. If the number is equidistant
/// from two integers, round it away from zero.
/// Examples
/// >>> closest_integer(value: "10")
/// 10
/// >>> closest_integer(value: "15.3")
/// 15
/// Note:
/// Rounding away from zero means that if the given number is equidistant
/// from two integers, the one you should return is the one that is the
/// farthest from zero. For example closest_integer("14.5") should
/// return 15 and closest_integer("-14.5") should return -15.
func closest_integer(value: String) -> Int {

    let number = Double(value)!
    let rounded = round(number)
    
    // Check if the number is exactly halfway between two integers
    if abs(rounded - number) == 0.5 {
        if number > 0 {
            return Int(ceil(number))
        } else {
            return Int(floor(number))
        }
    } else {
        return Int(rounded)
    }
}