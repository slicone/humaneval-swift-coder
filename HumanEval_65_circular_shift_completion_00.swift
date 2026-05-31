
/// Circular shift the digits of the integer x, shift the digits right by shift
/// and return the result as a string.
/// If shift > number of digits, return digits reversed.
/// >>> circular_shift(x: 12, shift: 1)
/// "21"
/// >>> circular_shift(x: 12, shift: 2)
/// "12"
func circular_shift(x: Int, shift: Int) -> String {

    let numStr = String(x)
    if shift >= numStr.count {
        return numStr.reversed()
    }
    
    let shiftAmount = shift % numStr.count
    let shiftedPart = numStr.suffix(shiftAmount)
    let remainingPart = numStr.prefix(numStr.count - shiftAmount)
    return shiftedPart + remainingPart
}