//: # Structures
//: A struct groups values that belong together.
struct Student {
    var name: String
    var grades: [Int] = []

    var average: Double {
        grades.isEmpty ? 0 : Double(grades.reduce(0, +)) / Double(grades.count)
    }
}

//: Swift writes the initializer.
var halil = Student(name: "Halil", grades: [90, 95, 100])
print(halil.name, halil.average)
//> Halil 95.0

//: A struct is a value. Assigning it makes a copy.
var copy = halil
copy.name = "Yusuf"
print(halil.name, copy.name)
//> Halil Yusuf

//: `==` works after adding `Equatable`.
struct Point: Equatable {
    var x: Int
    var y: Int
}
print(Point(x: 1, y: 2) == Point(x: 1, y: 2))
//> true
