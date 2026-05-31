
/// Create a function encrypt that takes a string as an argument and
/// returns a string encrypted with the alphabet being rotated. 
/// The alphabet should be rotated in a manner such that the letters 
/// shift down by two multiplied to two places.
/// For example:
/// >>> encrypt(s: "hi")
/// "lm"
/// >>> encrypt(s: "asdfghjkl")
/// "ewhjklnop"
/// >>> encrypt(s: "gf")
/// "kj"
/// >>> encrypt(s: "et")
/// "ix"
func encrypt(s: String) -> String {

    let alphabet = "abcdefghijklmnopqrstuvwxyz"
    var result = ""
    
    for char in s {
        if let index = alphabet.index(of: char) {
            let newIndex = (index + 2 * 2) % alphabet.count
            result += alphabet[newIndex]
        } else {
            result += char
        }
    }
    
    return result
}