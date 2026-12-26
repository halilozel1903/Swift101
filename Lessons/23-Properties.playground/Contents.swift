//: # Properties
//: A stored property keeps a value. A computed one works it out each time.
struct Rectangle {
    var width: Double
    var height: Double

    var area: Double { width * height }

    var side: Double {
        get { width }
        set {
            width = newValue
            height = newValue
        }
    }
}
var rectangle = Rectangle(width: 3, height: 4)
print(rectangle.area)
//> 12.0
rectangle.side = 5
print(rectangle.area)
//> 25.0

//: `didSet` runs after a change.
struct Counter {
    var value = 0 {
        didSet { print("from \(oldValue) to \(value)") }
    }
}
var counter = Counter()
counter.value = 3
//> from 0 to 3

//: `lazy` waits until someone needs the value.
struct Report {
    lazy var text: String = {
        print("writing …")
        return "Done"
    }()
}
var report = Report()
print(report.text)
print(report.text)
//> writing …
//> Done
//> Done

//: `static` belongs to the type, and `private(set)` can only be changed from inside.
struct Ticket {
    static let price = 40
    private(set) var isUsed = false

    mutating func use() { isUsed = true }
}
var ticket = Ticket()
ticket.use()
print(Ticket.price, ticket.isUsed)
//> 40 true
