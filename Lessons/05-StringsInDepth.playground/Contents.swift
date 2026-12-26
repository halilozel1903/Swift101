//: # Working with strings
import Foundation

let text = "I love iOS programming"

//: `split` cuts a text into parts, and `joined` puts parts together.
let words = text.split(separator: " ")
print(words)
//> ["I", "love", "iOS", "programming"]
print(words.joined(separator: "-"))
//> I-love-iOS-programming

//: `prefix`, `suffix` and `dropFirst` take a part of a text.
print(text.prefix(6), "|", text.suffix(11), "|", text.dropFirst(7))
//> I love | programming | iOS programming

//: A string is a collection of characters. It has no number as an index, because a character can have any size.
let index = text.index(text.startIndex, offsetBy: 2)
print(text[index])
//> l
for character in "iOS" {
    print(character)
}
//> i
//> O
//> S

//: One character on the screen counts as one, even when it takes many bytes.
let flag = "🇹🇷"
print(flag.count, flag.utf8.count)
//> 1 8

//: These need `import Foundation`.
print("  too much space  ".trimmingCharacters(in: .whitespaces))
//> too much space
print(text.replacingOccurrences(of: "iOS", with: "Swift"))
//> I love Swift programming
