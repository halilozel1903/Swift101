//: # Strings
let food = "baklava"

//: `\( )` puts a value into a text.
print("I like \(food).")
//> I like baklava.

//: Three quotes make a text with many lines.
let letter = """
    Dear reader,
    this text has two lines.
    """
print(letter)
//> Dear reader,
//> this text has two lines.

//: Join texts with `+` or add to the end with `+=`.
var sentence = "Swift" + " is"
sentence += " fun"
print(sentence)
//> Swift is fun

print(sentence.count, sentence.isEmpty)
//> 12 false
print(sentence.uppercased())
//> SWIFT IS FUN
print(sentence.hasPrefix("Swift"), sentence.hasSuffix("boring"), sentence.contains("fun"))
//> true false true

//: `==` compares two texts. Capital letters matter.
print("swift" == "Swift", "swift" == "Swift".lowercased())
//> false true
