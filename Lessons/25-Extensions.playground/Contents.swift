//: # Extensions
//: An extension adds something to a type, even to one that isn't yours.
extension Int {
    var isEven: Bool { isMultiple(of: 2) }

    func times(_ action: () -> Void) {
        for _ in 0..<self { action() }
    }
}
print(4.isEven, 7.isEven)
//> true false
2.times { print("Hey") }
//> Hey
//> Hey

extension String {
    var isPalindrome: Bool {
        let letters = lowercased().filter(\.isLetter)
        return letters == String(letters.reversed())
    }
}
print("Never odd or even".isPalindrome, "Swift".isPalindrome)
//> true false

//: Only for arrays of numbers
extension Array where Element == Double {
    var average: Double? {
        isEmpty ? nil : reduce(0, +) / Double(count)
    }
}
print([1.0, 2.0, 6.0].average ?? 0)
//> 3.0
