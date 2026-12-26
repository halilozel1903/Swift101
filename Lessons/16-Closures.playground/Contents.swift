//: # Closures
//: A closure is a function without a name. It can be stored in a constant.
let square = { (number: Int) -> Int in
    number * number
}
print(square(5))
//> 25

//: Many functions take a closure. `$0` is its first value.
let numbers = [4, 8, 15, 16, 23, 42]
print(numbers.map { $0 * 2 })
//> [8, 16, 30, 32, 46, 84]
print(numbers.filter { $0.isMultiple(of: 2) })
//> [4, 8, 16, 42]
print(numbers.reduce(0) { $0 + $1 })
//> 108

//: They can be combined.
let names = ["halil", "ada", "grace"]
let long = names
    .filter { $0.count > 3 }
    .map { $0.uppercased() }
    .sorted()
print(long)
//> ["GRACE", "HALIL"]

//: A closure keeps the variables it uses.
func makeCounter() -> () -> Int {
    var count = 0
    return {
        count += 1
        return count
    }
}
let next = makeCounter()
print(next(), next(), next())
//> 1 2 3
