//: # Protocols
//: A protocol says what a type can do. Each type decides how.
protocol Animal {
    var name: String { get }
    func sound() -> String
}

struct Cat: Animal {
    let name: String
    func sound() -> String { "Meow" }
}
struct Dog: Animal {
    let name: String
    func sound() -> String { "Woof" }
}

//: An extension gives every animal the same method.
extension Animal {
    func introduce() -> String { "\(name) says \(sound())" }
}

//: `any Animal` can hold different types.
let animals: [any Animal] = [Cat(name: "Minnoş"), Dog(name: "Karabaş")]
for animal in animals {
    print(animal.introduce())
}
//> Minnoş says Meow
//> Karabaş says Woof

//: Protocols of Swift give types new abilities.
struct Version: Comparable, CustomStringConvertible {
    let major: Int
    let minor: Int

    var description: String { "\(major).\(minor)" }

    static func < (left: Version, right: Version) -> Bool {
        (left.major, left.minor) < (right.major, right.minor)
    }
}
let versions = [Version(major: 6, minor: 0), Version(major: 5, minor: 10), Version(major: 5, minor: 9)]
print(versions.sorted())
//> [5.9, 5.10, 6.0]
