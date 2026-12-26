//: # Struct or class?
//: The same change, once with a struct and once with a class
struct GhostStruct {
    var isAlive = true
}
final class GhostClass {
    var isAlive = true
}

let ghost = GhostStruct()
var copy = ghost
copy.isAlive = false
print("struct:", ghost.isAlive, copy.isAlive)
//> struct: true false

let sharedGhost = GhostClass()
let reference = sharedGhost
reference.isAlive = false
print("class:", sharedGhost.isAlive, reference.isAlive)
//> class: false false

/*:
 Start with a struct. It is simple, and nobody else can change your copy.

 Take a class when many parts of the app have to see the same object, or when a framework such as UIKit asks for one.
 */

//: Two objects that point to each other never go away. `weak` breaks the circle.
final class Owner {
    var pet: Pet?
    deinit { print("The owner is gone") }
}
final class Pet {
    weak var owner: Owner?
    deinit { print("The pet is gone") }
}
var owner: Owner? = Owner()
owner?.pet = Pet()
owner?.pet?.owner = owner
owner = nil
//> The owner is gone
//> The pet is gone
