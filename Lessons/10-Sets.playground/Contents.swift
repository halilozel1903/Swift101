//: # Sets
//: A set keeps each value once and has no order. It is very fast at finding out if a value is in it.
var letters: Set = ["a", "l", "i", "a"]
print(letters.count)
//> 3

letters.insert("h")
letters.remove("a")
print(letters.contains("l"), letters.contains("a"))
//> true false
print(letters.sorted())
//> ["h", "i", "l"]

//: Compare two groups
let football: Set = ["Halil", "Yusuf", "Emre"]
let basketball: Set = ["Emre", "Sinan"]
print(football.intersection(basketball))
//> ["Emre"]
print(football.union(basketball).count)
//> 4
print(football.subtracting(basketball).sorted())
//> ["Halil", "Yusuf"]

//: A set removes the duplicates of an array.
let numbers = [3, 1, 3, 2, 1]
print(Set(numbers).sorted())
//> [1, 2, 3]
