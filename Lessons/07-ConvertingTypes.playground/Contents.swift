//: # Converting types
//: Whole number and decimal number
print(Double(5), Int(12.99))
//> 5.0 12

//: A number always becomes a text.
print(String(42) + "!")
//> 42!

//: A text only becomes a number when it looks like one. That's why the result is an optional.
print(Int("123") ?? 0, Int("12a") ?? 0)
//> 123 0
if let number = Int("123") {
    print(number + 1)
}
//> 124

print(String(true), Bool("false") ?? true)
//> true false

//: Another base: 255 in hexadecimal, and 1010 in binary
print(String(255, radix: 16), Int("1010", radix: 2) ?? 0)
//> ff 10

//: A character and its number in Unicode
print(UnicodeScalar("A").value)
//> 65
