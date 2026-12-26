//: # Dictionaries
//: A dictionary finds a value by its key.
var founded = ["Beşiktaş": 1903, "Galatasaray": 1905]

//: The value is an optional, because the key could be missing.
print(founded["Beşiktaş"] ?? 0)
//> 1903
print(founded["Trabzonspor"] == nil)
//> true

founded["Fenerbahçe"] = 1907
founded["Trabzonspor"] = 1976
founded["Trabzonspor"] = 1967
print(founded.count)
//> 4

//: `nil` removes a key.
founded["Trabzonspor"] = nil
print(founded.count)
//> 3

//: A dictionary has no order. Sort it to print it.
for (team, year) in founded.sorted(by: { $0.value < $1.value }) {
    print(team, year)
}
//> Beşiktaş 1903
//> Galatasaray 1905
//> Fenerbahçe 1907

print(founded.keys.sorted())
//> ["Beşiktaş", "Fenerbahçe", "Galatasaray"]

//: `default` helps with counting.
var letters: [Character: Int] = [:]
for letter in "banana" {
    letters[letter, default: 0] += 1
}
print(letters["a"] ?? 0, letters["n"] ?? 0)
//> 3 2
