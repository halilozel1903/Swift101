//: # Booleans
//: A `Bool` is `true` or `false`.
let isRaining = true
let hasUmbrella = false

//: `!` turns it around.
print(!isRaining)
//> false

//: `&&` needs both to be true. `||` needs one of them.
print(isRaining && hasUmbrella, isRaining || hasUmbrella)
//> false true

//: Comparing two values gives a `Bool`.
let age = 20
print(age == 20, age != 20, age > 18, age <= 18)
//> true false true false

var isOn = false
isOn.toggle()
print(isOn)
//> true

//: The table of `&&` and `||`
for a in [true, false] {
    for b in [true, false] {
        print(a, b, "and:", a && b, "or:", a || b)
    }
}
//> true true and: true or: true
//> true false and: false or: true
//> false true and: false or: true
//> false false and: false or: false
