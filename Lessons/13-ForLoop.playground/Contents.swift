//: # For loops
//: `for` runs once for each value.
let fruits = ["apple", "banana", "melon"]
for fruit in fruits {
    print(fruit)
}
//> apple
//> banana
//> melon

//: A range with both ends, and one without the last number
for number in 1...3 {
    print(number)
}
//> 1
//> 2
//> 3
var sum = 0
for number in 0..<5 {
    sum += number
}
print(sum)
//> 10

//: `enumerated` also counts.
for (index, fruit) in fruits.enumerated() {
    print("\(index + 1). \(fruit)")
}
//> 1. apple
//> 2. banana
//> 3. melon

//: Steps, and backwards
for number in stride(from: 10, through: 0, by: -5) {
    print(number)
}
//> 10
//> 5
//> 0

//: `where` picks values, `continue` skips one and `break` ends the loop.
for number in 1...20 where number.isMultiple(of: 3) {
    if number == 6 { continue }
    if number > 12 { break }
    print(number)
}
//> 3
//> 9
//> 12
