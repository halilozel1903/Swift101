//: # Optionals
//: An optional has a value, or it is `nil`. The `?` after the type says so.
var nickname: String?
print(nickname == nil)
//> true
nickname = "Hal"

//: `if let` runs only when there is a value.
if let nickname {
    print("Hi, \(nickname)")
} else {
    print("No nickname")
}
//> Hi, Hal

//: `??` gives another value for `nil`.
let typed = "abc"
let age = Int(typed) ?? 18
print(age)
//> 18

//: `guard let` leaves the function when the value is missing.
func double(_ text: String) -> String {
    guard let number = Int(text) else { return "\(text) is not a number" }
    return "\(number * 2)"
}
print(double("21"), "|", double("x"))
//> 42 | x is not a number

//: `!` takes the value without a check. The program stops when it is `nil`, so use it only when you are sure.
let five = Int("5")!
print(five)
//> 5
