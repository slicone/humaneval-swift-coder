
/// You have to write a function which validates a given date string and
/// returns true if the date is valid otherwise false.
/// The date is valid if all of the following rules are satisfied:
/// 1. The date string is not empty.
/// 2. The number of days is not less than 1 or higher than 31 days for months 1,3,5,7,8,10,12. And the number of days is not less than 1 or higher than 30 days for months 4,6,9,11. And, the number of days is not less than 1 or higher than 29 for the month 2.
/// 3. The months should not be less than 1 or higher than 12.
/// 4. The date should be in the format: mm-dd-yyyy
/// >>> valid_date(date: "03-11-2000")
/// true
/// >>> valid_date(date: "15-01-2012")
/// false
/// >>> valid_date(date: "04-0-2040")
/// false
/// >>> valid_date(date: "06-04-2020")
/// true
/// >>> valid_date(date: "06/04/2020")
/// false
func valid_date(date: String) -> Bool {

    let components = date.components(separatedBy: "-")
    
    guard components.count == 3 else {
        return false
    }
    
    guard let year = Int(components[2]), year >= 1900 && year <= 2020 else {
        return false
    }
    
    guard let month = Int(components[0]), month >= 1 && month <= 12 else {
        return false
    }
    
    guard let day = Int(components[1]), day >= 1 && day <= 31 else {
        return false
    }
    
    switch month {
    case 2:
        return day <= 29
    case 4, 6, 9, 11:
        return day <= 30
    default:
        return day <= 31
    }
}