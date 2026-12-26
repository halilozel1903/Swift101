//: # Switch
//: Only the first case that fits runs. It needs no `break`.
for number in [100, 15, 7] {
    switch number {
    case 100:
        print("one hundred")
    case 10, 15:
        print("ten or fifteen")
    default:
        print("something else")
    }
}
//> one hundred
//> ten or fifteen
//> something else

//: Ranges
func describe(temperature: Int) -> String {
    switch temperature {
    case ..<0: "freezing"
    case 0..<15: "cold"
    case 15..<28: "nice"
    default: "hot"
    }
}
print(describe(temperature: -3), describe(temperature: 20), describe(temperature: 35))
//> freezing nice hot

//: Characters
for letter in "Swift" {
    switch letter.lowercased() {
    case "a", "e", "i", "o", "u": print(letter, "vowel")
    default: print(letter, "consonant")
    }
}
//> S consonant
//> w consonant
//> i vowel
//> f consonant
//> t consonant

//: Two values at once, with a name for a value and a condition
for point in [(0, 0), (0, 5), (3, 0), (2, 2)] {
    switch point {
    case (0, 0): print("in the center")
    case (0, let y) where y > 0: print("\(y) above the center")
    case (_, 0): print("on the horizontal line")
    default: print("somewhere else")
    }
}
//> in the center
//> 5 above the center
//> on the horizontal line
//> somewhere else
