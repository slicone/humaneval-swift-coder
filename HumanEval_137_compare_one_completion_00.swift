
enum Value: Equatable, Hashable {
    case intValue(Int)
    case doubleValue(Double)
    case stringValue(String)
}

            
/// Create a function that takes integers, floats, or strings representing
/// real numbers, and returns the larger variable in its given variable type.
/// Return nil if the values are equal.
/// Note: If a real number is represented as a string, the floating point might be . or ,
/// >>> compare_one(a: .intValue(1), b: .doubleValue(2.5))
/// .doubleValue(2.5)
/// >>> compare_one(a: .intValue(1), b: .stringValue("2,3"))
/// .stringValue("2,3")
/// >>> compare_one(a: .stringValue("5,1"), b: .stringValue("6"))
/// .stringValue("6")
/// >>> compare_one(a: .stringValue("1"), b: .intValue(1))
/// nil
func compare_one(a: Value, b: Value) -> Value? {
 
    switch (a, b) {
        case (.intValue(let aInt), .intValue(let bInt)):
            return aInt > bInt ? .intValue(aInt) : .intValue(bInt)
        case (.doubleValue(let aDouble), .doubleValue(let bDouble)):
            return aDouble > bDouble ? .doubleValue(aDouble) : .doubleValue(bDouble)
        case (.stringValue(let aString), .stringValue(let bString)):
            let aFloat = Float(aString)!
            let bFloat = Float(bString)!
            return aFloat > bFloat ? .doubleValue(aFloat) : .doubleValue(bFloat)
        default:
            return nil
    }
}