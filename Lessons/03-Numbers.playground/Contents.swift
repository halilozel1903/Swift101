//: # Numbers
//: `Int` is for whole numbers and `Double` for numbers with a decimal point.
let apples = 7
let price = 2.5

print(apples + 3, apples - 3, apples * 3)
//> 10 4 21

//: Dividing two whole numbers drops the rest. `%` gives the rest.
print(apples / 2, apples % 2)
//> 3 1

//: Swift doesn't mix number types. Convert one of them first.
let total = Double(apples) * price
print(total)
//> 17.5

//: `Double` stores numbers in binary, so some decimals are not exact.
print(0.1 + 0.2)
//> 0.30000000000000004
print(0.1 + 0.2 == 0.3)
//> false

//: `Float` has about 7 digits, `Double` about 15. Use `Double` when you have no reason for something else.
print(Float.pi, Double.pi)
//> 3.1415925 3.141592653589793

//: Underscores make long numbers easy to read.
let people = 85_000_000
print(people)
//> 85000000

print(Int(3.7), 7.isMultiple(of: 7), abs(-5), max(3, 9), min(3, 9))
//> 3 true 5 9 3
