
/// Given the lengths of the three sides of a triangle. Return the area of
/// the triangle rounded to 2 decimal points if the three sides form a valid triangle. 
/// Otherwise return -1
/// Three sides make a valid triangle when the sum of any two sides is greater 
/// than the third side.
/// Example:
/// >>> triangle_area(a: 3, b: 4, c: 5)
/// 6.0
/// >>> triangle_area(a: 1, b: 2, c: 10)
/// -1
func triangle_area(a: Int, b: Int, c: Int) -> Double {
    
    // Check if the sides form a valid triangle
    guard a + b > c && a + c > b && b + c > a else {
        return -1
    }
    
    // Calculate the semi-perimeter
    let s = (a + b + c) / 2
    
    // Calculate the area using Heron's formula
    let area = sqrt(s * (s - a) * (s - b) * (s - c))
    
    // Round the area to 2 decimal points
    return round(area * 100) / 100
}