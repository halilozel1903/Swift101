//: # Generics
//: `T` stands for any type. The caller decides which one.
func swapped<T>(_ pair: (T, T)) -> (T, T) {
    (pair.1, pair.0)
}
print(swapped((1, 2)), swapped(("a", "b")))
//> (2, 1) ("b", "a")

//: A condition says what the type has to be able to do.
func largest<T: Comparable>(of values: [T]) -> T? {
    guard var result = values.first else { return nil }
    for value in values where value > result {
        result = value
    }
    return result
}
print(largest(of: [3, 9, 4]) ?? 0, largest(of: ["pear", "apple"]) ?? "")
//> 9 pear

//: A generic type
struct Stack<Element> {
    private var items: [Element] = []

    var isEmpty: Bool { items.isEmpty }
    mutating func push(_ item: Element) { items.append(item) }
    mutating func pop() -> Element? { items.popLast() }
}
var stack = Stack<String>()
stack.push("first")
stack.push("second")
print(stack.pop() ?? "", stack.pop() ?? "", stack.pop() ?? "nothing", stack.isEmpty)
//> second first nothing true

//: `some` is the short form for a generic parameter.
func total(_ numbers: some Collection<Int>) -> Int {
    numbers.reduce(0, +)
}
print(total([1, 2, 3]), total(Set([4, 4, 5])))
//> 6 9
