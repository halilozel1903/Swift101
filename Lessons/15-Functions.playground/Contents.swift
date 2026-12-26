//: # Functions
//: A function gives a name to some code.
func sayHello() {
    print("Hello, developer")
}
sayHello()
//> Hello, developer

//: Parameters go in, and a result comes out.
func sum(x: Int, y: Int) -> Int {
    x + y
}
print(sum(x: 20, y: 50))
//> 70

//: A parameter can have one name for the caller and one inside. `_` means no name. `=` gives a default value.
func greet(_ name: String, from city: String = "Istanbul") -> String {
    "\(name) from \(city)"
}
print(greet("Halil"), "|", greet("Ada", from: "London"))
//> Halil from Istanbul | Ada from London

//: A tuple returns more than one value.
func smallestAndLargest(of numbers: [Int]) -> (min: Int, max: Int)? {
    guard let min = numbers.min(), let max = numbers.max() else { return nil }
    return (min, max)
}
if let result = smallestAndLargest(of: [8, -6, 109, 3]) {
    print(result.min, result.max)
}
//> -6 109

//: Any number of values
func average(_ numbers: Double...) -> Double {
    numbers.isEmpty ? 0 : numbers.reduce(0, +) / Double(numbers.count)
}
print(average(1, 2, 6))
//> 3.0

//: `inout` changes the variable of the caller.
func double(_ number: inout Int) {
    number *= 2
}
var points = 21
double(&points)
print(points)
//> 42
