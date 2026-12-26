//: # Working with optionals
//: `?.` goes on only when there is a value. The result is an optional too.
struct Address {
    var street: String?
}
struct Person {
    var name: String
    var address: Address?
}
let halil = Person(name: "Halil", address: Address(street: "Bağdat Avenue"))
let ada = Person(name: "Ada", address: nil)
print(halil.address?.street?.count ?? 0, ada.address?.street?.count ?? 0)
//> 13 0

//: `map` changes the value inside.
let price: Double? = 9.5
let label = price.map { "\($0) TL" } ?? "free"
print(label)
//> 9.5 TL

//: `compactMap` throws away every `nil`.
let texts = ["1", "two", "3", "four"]
print(texts.compactMap { Int($0) })
//> [1, 3]

//: Two optionals at once
if let first = Int("6"), let second = Int("7"), first < second {
    print(first * second)
}
//> 42

//: An optional is an enum with two cases.
for text in ["3", "x"] {
    switch Int(text) {
    case .some(let value): print("There is \(value)")
    case .none: print("There is nothing")
    }
}
//> There is 3
//> There is nothing
