//: # Enumerations
//: An enum lists every possible value.
enum Direction {
    case north, south, east, west
}

//: `switch` has to cover each case, so you can't forget one.
func arrow(for direction: Direction) -> String {
    switch direction {
    case .north: "up"
    case .south: "down"
    case .east, .west: "to the side"
    }
}
print(arrow(for: .north), arrow(for: .west))
//> up to the side

//: Raw values
enum Month: Int, CaseIterable {
    case january = 1, february, march, april, may, june
    case july, august, september, october, november, december
}
print(Month.may.rawValue, Month.allCases.count)
//> 5 12
if let month = Month(rawValue: 9) {
    print(month)
}
//> september

//: Each case can carry values of its own.
enum Payment {
    case cash(Int)
    case card(number: String, months: Int)
}
func describe(_ payment: Payment) -> String {
    switch payment {
    case .cash(let amount): "\(amount) in cash"
    case .card(let number, let months): "card \(number.suffix(4)), \(months) months"
    }
}
print(describe(.cash(50)), "|", describe(.card(number: "1111222233334444", months: 3)))
//> 50 in cash | card 4444, 3 months

//: An enum can have functions and properties.
enum Light {
    case red, yellow, green

    var next: Light {
        switch self {
        case .red: .green
        case .green: .yellow
        case .yellow: .red
        }
    }
}
print(Light.red.next)
//> green
