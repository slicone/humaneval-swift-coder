
/// Create a function which takes a string representing a file's name, and returns
/// 'Yes' if the the file's name is valid, and returns 'No' otherwise.
/// A file's name is considered to be valid if and only if all the following conditions 
/// are met:
/// - There should not be more than three digits ('0'-'9') in the file's name.
/// - The file's name contains exactly one dot '.'
/// - The substring before the dot should not be empty, and it starts with a letter from 
/// the latin alphapet ('a'-'z' and 'A'-'Z').
/// - The substring after the dot should be one of these: ['txt', 'exe', 'dll']
/// Examples:
/// >>> file_name_check(file_name: "example.txt")
/// "Yes"
/// >>> file_name_check(file_name: "1example.dll")
/// "No"
func file_name_check(file_name: String) -> String {

    let parts = file_name.components(separatedBy: ".")
    
    // Check for exactly one dot
    guard parts.count == 2 else {
        return "No"
    }
    
    // Extract the prefix and suffix
    let prefix = parts[0]
    let suffix = parts[1]
    
    // Check for the correct number of digits
    let digitCount = prefix.filter { $0.isDigit }.count
    
    // Check for the correct prefix format
    guard !prefix.isEmpty && prefix.first!.isLetter else {
        return "No"
    }
    
    // Check for the correct suffix format
    guard ["txt", "exe", "dll"].contains(suffix) else {
        return "No"
    }
    
    // Check for more than three digits
    if digitCount > 3 {
        return "No"
    }
    
    return "Yes"
}