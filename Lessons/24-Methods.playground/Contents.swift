//: # Methods
//: A method is a function of a type. `self` is the value it was called on.
struct Area {
    var length: Int
    var width: Int

    func size() -> Int {
        length * width
    }

    //: A method that changes a struct needs `mutating`.
    mutating func scale(by factor: Int) {
        length *= factor
        width *= factor
    }

    //: A static method is called on the type.
    static func square(_ side: Int) -> Area {
        Area(length: side, width: side)
    }
}
var area = Area(length: 3, width: 5)
print(area.size())
//> 15
area.scale(by: 3)
print(area.length, area.width, area.size())
//> 9 15 135
print(Area.square(4).size())
//> 16

//: `[ ]` for a type of your own
struct TimesTable {
    let number: Int

    subscript(factor: Int) -> Int {
        number * factor
    }
}
let seven = TimesTable(number: 7)
print(seven[6])
//> 42
