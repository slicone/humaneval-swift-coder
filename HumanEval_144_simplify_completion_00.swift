
/// Your task is to implement a function that will simplify the expression
/// x * n. The function returns true if x * n evaluates to a whole number and false
/// otherwise. Both x and n, are string representation of a fraction, and have the following format,
/// <numerator>/<denominator> where both numerator and denominator are positive whole numbers.
/// You can assume that x, and n are valid fractions, and do not have zero as denominator.
/// >>> simplify(x: "1/5", n: "5/1")
/// true
/// >>> simplify(x: "1/6", n: "2/1")
/// false
/// >>> simplify(x: "7/10", n: "10/2")
/// false
func simplify(x: String, n: String) -> Bool {
    
    let partsX = x.components(separatedBy: "/")
    let partsN = n.components(separatedBy: "/")
    
    let numeratorX = Int(partsX[0])!
    let denominatorX = Int(partsX[1])!
    let numeratorN = Int(partsN[0])!
    let denominatorN = Int(partsN[1])!
    
    let simplifiedNumerator = (numeratorX * numeratorN) / gcd(denominatorX, denominatorN)
    let simplifiedDenominator = denominatorX
    
    return simplifiedNumerator % simplifiedDenominator == 0
}