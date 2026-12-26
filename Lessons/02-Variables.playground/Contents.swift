//: # Variables and constants
//: `var` makes a variable. Its value can change.
var score = 10
score = 25
score += 5
print(score)
//> 30

//: `let` makes a constant. It gets a value once. Use it unless the value has to change.
let year = 2026
// year = 2027   // error: cannot assign to value: 'year' is a 'let' constant
print(year)
//> 2026

//: Swift finds the type by itself. You can also write it.
let city: String = "Istanbul"
let height: Double = 1.80
print(type(of: score), type(of: city), type(of: height))
//> Int String Double

//: A constant can get its value later, but only once.
let greeting: String
if score > 20 {
    greeting = "Well done"
} else {
    greeting = "Try again"
}
print(greeting)
//> Well done
