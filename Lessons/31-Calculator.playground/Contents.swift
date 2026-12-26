//: # Example: calculator
//: Uses enums, optionals and `switch`.
enum Operation: Character, CaseIterable {
    case add = "+", subtract = "-", multiply = "*", divide = "/"

    func apply(_ a: Double, _ b: Double) -> Double? {
        switch self {
        case .add: a + b
        case .subtract: a - b
        case .multiply: a * b
        case .divide: b == 0 ? nil : a / b
        }
    }
}

func calculate(_ text: String) -> String {
    let parts = text.split(separator: " ")
    guard parts.count == 3,
        let a = Double(parts[0]), let b = Double(parts[2]),
        parts[1].count == 1, let sign = parts[1].first, let operation = Operation(rawValue: sign)
    else { return "I don't understand \"\(text)\"" }
    guard let result = operation.apply(a, b) else { return "You can't divide by zero" }
    return "\(text) = \(result)"
}

for text in ["10 + 5", "10 - 5", "10 * 5", "10 / 4", "10 / 0", "ten + 5"] {
    print(calculate(text))
}
//> 10 + 5 = 15.0
//> 10 - 5 = 5.0
//> 10 * 5 = 50.0
//> 10 / 4 = 2.5
//> You can't divide by zero
//> I don't understand "ten + 5"
