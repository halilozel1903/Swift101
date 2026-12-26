//: # While loops
//: `while` runs as long as the condition is true. Use it when you don't know how often.
var number = 100
var steps = 0
while number > 1 {
    number /= 2
    steps += 1
}
print(steps)
//> 6

//: `repeat` runs at least once, because it checks at the end.
var tries = 0
repeat {
    tries += 1
} while tries < 0
print(tries)
//> 1

//: A label ends the outer loop from inside the inner one.
search: while true {
    for row in 1...9 {
        for column in 1...9 where row * column == 42 {
            print("\(row) × \(column) = 42")
            break search
        }
    }
}
//> 6 × 7 = 42
