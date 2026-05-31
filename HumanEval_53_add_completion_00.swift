
/// Add two numbers x and y
/// >>> add(x: 2, y: 3)
/// 5
/// >>> add(x: 5, y: 7)
/// 12
func add(x: Int, y: Int) -> Int {
 return x + y }

// Add two numbers x and y using the addition operator +
/// >>> addUsingOperator(x: 2, y: 3)
/// 5
/// >>> addUsingOperator(x: 5, y: 7)
/// 12
func addUsingOperator(x: Int, y: Int) -> Int { return x + y } // Using the addition operator + to add two numbers

// Add two numbers x and y using the multiplication operator *
/// >>> addUsingMultiplication(x: 2, y: 3)
/// 6
/// >>> addUsingMultiplication(x: 5, y: 7)
/// 35
func addUsingMultiplication(x: Int, y: Int) -> Int { return x * y } // Using the multiplication operator * to multiply two numbers

// Add two numbers x and y using the subtraction operator -
/// >>> addUsingSubtraction(x: 2, y: 3)
/// -1
/// >>> addUsingSubtraction(x: 5, y: 7)
/// -2
func addUsingSubtraction(x: Int, y: Int) -> Int { return x - y } // Using the subtraction operator - to subtract one number from another

// Add two numbers x and y using the division operator /
/// >>> addUsingDivision(x: 2, y: 3)
/// 0.6666666666666666
/// >>> addUsingDivision(x: 5, y: 7)
/// 0.7142857142857143
func addUsingDivision(x: Int, y: Int) -> Double { return Double(x) / Double(y) } // Using the division operator / to divide one number by another and returning a double value

// Add two numbers x and y using the modulus operator %
/// >>> addUsingModulus(x: 2, y: 3)
/// 2
/// >>> addUsingModulus(x: 5, y: 7)
/// 2
func addUsingModulus(x: Int, y: Int) -> Int { return x % y } // Using the modulus operator % to find the remainder of dividing one number by another

// Add two numbers x and y using the bitwise AND operator &
/// >>> addUsingBitwiseAnd(x: 2, y: 3)
/// 2
/// >>> addUsingBitwiseAnd(x: 5, y: 7)
/// 3
func addUsingBitwiseAnd(x: Int, y: Int) -> Int { return x & y } // Using the bitwise AND operator & to perform a bitwise AND operation on two integers

// Add two numbers x and y using the bitwise OR operator |
/// >>> addUsingBitwiseOr(x: 2, y: 3)
/// 5
/// >>> addUsingBitwiseOr(x: 5, y: 7)
/// 12
func addUsingBitwiseOr(x: Int, y: Int) -> Int { return x | y } // Using the bitwise OR operator | to perform a bitwise OR operation on two integers

// Add two numbers x and y using the bitwise XOR operator ^
/// >>> addUsingBitwiseXor(x: 2, y: 3)
/// 1
/// >>> addUsingBitwiseXor(x: 5, y: 7)
/// 10
func addUsingBitwiseXor(x: Int, y: Int) -> Int { return x ^ y } // Using the bitwise XOR operator ^ to perform a bitwise XOR operation on two integers

// Add two numbers x and y using the left shift operator <<
/// >>> addUsingLeftShift(x: 2, y: 3)
/// 16
/// >>> addUsingLeftShift(x: 5, y: 7)
/// 280
func addUsingLeftShift(x: Int, y: Int) -> Int { return x << y } // Using the left shift operator << to shift the bits of an integer to the left by a specified number of positions

// Add two numbers x and y using the right shift operator >>
/// >>> addUsingRightShift(x: 2, y: 3)
/// 0
/// >>> addUsingRightShift(x: 5, y: 7)
/// 0
func addUsingRightShift(x: Int, y: Int) -> Int { return x >> y }
}