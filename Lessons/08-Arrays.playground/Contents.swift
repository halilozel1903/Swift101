//: # Arrays
//: An array keeps values of one type in order.
var teams = ["Real Madrid", "Barcelona", "Beşiktaş"]

//: The first index is 0.
print(teams[0], teams.count)
//> Real Madrid 3

teams.append("Liverpool")
teams.insert("Juventus", at: 1)
teams[0] = "Milan"
print(teams)
//> ["Milan", "Juventus", "Barcelona", "Beşiktaş", "Liverpool"]

let removed = teams.remove(at: 1)
print(removed, teams.contains("Juventus"))
//> Juventus false

//: `teams[10]` would stop the program. `first` and `last` are safe, because they are optionals.
print(teams.first ?? "empty", teams.last ?? "empty")
//> Milan Liverpool

//: `sorted` makes a new array. `sort` changes the array itself.
let numbers = [19, 3, 99, 4]
print(numbers.sorted(), numbers.sorted(by: >))
//> [3, 4, 19, 99] [99, 19, 4, 3]
print(numbers)
//> [19, 3, 99, 4]

//: A slice with a range
print(numbers[1...2], numbers.prefix(2))
//> [3, 99] [19, 3]

//: An empty array needs a type.
var names: [String] = []
print(names.isEmpty)
//> true
names += ["Halil", "İbrahim"]
print(names.count)
//> 2
