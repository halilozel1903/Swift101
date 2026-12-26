//: # Type casting
class Vehicle {
    let name: String
    init(name: String) { self.name = name }
}
final class Car: Vehicle {
    let doors = 4
}
final class Bike: Vehicle {
    let hasBell = true
}
let garage = [Car(name: "Togg"), Bike(name: "Bisan"), Car(name: "Fiat")]

//: `is` checks the type.
print(garage.filter { $0 is Car }.count)
//> 2

//: `as?` tries to change it, and gives `nil` when it doesn't fit.
for vehicle in garage {
    if let car = vehicle as? Car {
        print(car.name, car.doors)
    } else if let bike = vehicle as? Bike {
        print(bike.name, bike.hasBell)
    }
}
//> Togg 4
//> Bisan true
//> Fiat 4

//: `Any` holds everything. `switch` finds out what it is.
let things: [Any] = [1903, 3.14, "Beşiktaş", (3, 5)]
for thing in things {
    switch thing {
    case let number as Int: print("whole number", number)
    case let number as Double: print("decimal number", number)
    case let text as String: print("text", text)
    case let (x, y) as (Int, Int): print("point", x, y)
    default: print("something else")
    }
}
//> whole number 1903
//> decimal number 3.14
//> text Beşiktaş
//> point 3 5
