//: # If and else
//: Swift checks from top to bottom and runs the first block that fits.
for grade in [1.8, 2.5, 3.26, 4.5] {
    if grade < 2.0 {
        print(grade, "You have to work harder to graduate")
    } else if grade < 3.0 {
        print(grade, "Enough to graduate")
    } else if grade <= 4.0 {
        print(grade, "Very good")
    } else {
        print(grade, "There is no grade above 4")
    }
}
//> 1.8 You have to work harder to graduate
//> 2.5 Enough to graduate
//> 3.26 Very good
//> 4.5 There is no grade above 4

//: Two conditions
let hasMoney = true
let isTired = false
if hasMoney && !isTired {
    print("Go out and have fun")
}
//> Go out and have fun

//: `if` can also give a value.
let mood = if isTired { "tired" } else { "awake" }
print(mood)
//> awake

//: The short form for two values: condition ? yes : no
let age = 17
print(age >= 18 ? "You can vote" : "You can't vote yet")
//> You can't vote yet

//: `guard` leaves a function early when something is wrong.
func divide(_ a: Int, by b: Int) -> String {
    guard b != 0 else { return "You can't divide by zero" }
    return "\(a / b)"
}
print(divide(10, by: 2), "|", divide(10, by: 0))
//> 5 | You can't divide by zero
