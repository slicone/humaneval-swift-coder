
/// Given two arrays operator, and operand. The first array has basic algebra operations, and 
/// the second array is an array of integers. Use the two given arrays to build the algebric 
/// expression and return the evaluation of this expression.
/// The basic algebra operations:
/// Addition ( + ) 
/// Subtraction ( - ) 
/// Multiplication ( * ) 
/// Floor division ( // ) 
/// Exponentiation ( ** ) 
/// Example:
/// operator['+', '*', '-']
/// array = [2, 3, 4, 5]
/// result = 2 + 3 * 4 - 5
/// => result = 9
/// Note:
/// The length of operator array is equal to the length of operand array minus one.
/// Operand is an array of of non-negative integers.
/// Operator array has at least one operator, and operand array has at least two operands.
func do_algebra(operator: [String], operand: [Int]) -> Int {
    
    var result = operand[0]
    
    for i in 0..<operator.count {
        switch operator[i] {
            case "+":
                result += operand[i+1]
            case "-":
                result -= operand[i+1]
            case "*":
                result *= operand[i+1]
            case "//":
                result /= operand[i+1]
            case "**":
                result = pow(result, Double(operand[i+1]))
            default:
                break
        }
    }
    
    return result
}