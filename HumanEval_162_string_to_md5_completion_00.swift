
/// Given a string 'text', return its md5 hash equivalent string.
/// If 'text' is an empty string, return nil.
/// >>> string_to_md5(text: "Hello world")
/// "3e25960a79dbc69b674cd4ec67a72c62"
func string_to_md5(text: String) -> String? {

    if text.isEmpty {
        return nil
    }
    
    let data = text.data(using: .utf8)!
    let digest = Insecure.MD5.hash(data)
    let hexString = digest.map { String(format: "%02hhx", $0) }.joined()
    
    return hexString
}