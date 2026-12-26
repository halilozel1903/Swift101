# Swift 101

[![CI](https://github.com/halilozel1903/Swift101/actions/workflows/ci.yml/badge.svg)](https://github.com/halilozel1903/Swift101/actions/workflows/ci.yml)
![Swift 6](https://img.shields.io/badge/Swift-6-F05138?logo=swift&logoColor=white)
![33 lessons](https://img.shields.io/badge/lessons-33-blue)
[![License: MIT](https://img.shields.io/badge/license-MIT-green)](LICENSE)

Learn Swift from the first `print` to `async` and `await`, in 33 short lessons. Each lesson is a playground that takes a few minutes. After them, two small SwiftUI apps show how the pieces come together.

Every line that prints something is followed by its output:

```swift
let numbers = [19, 3, 99, 4]
print(numbers.sorted(), numbers.sorted(by: >))
//> [3, 4, 19, 99] [99, 19, 4, 3]
```

These outputs are tested. GitHub Actions runs all lessons and compares what they print with the `//>` lines, so what you read is what Swift does.

## Start

```bash
git clone https://github.com/halilozel1903/Swift101.git
```

**On a Mac:** open a file in the `Lessons` folder with Xcode 26 or newer and press the play button at the bottom. Then change something and run it again. That is the best way to learn.

**On Linux or without Xcode:** install Swift from [swift.org](https://www.swift.org/install/) and run a lesson in the terminal:

```bash
swift Lessons/01-HelloWorld.playground/Contents.swift
```

## Lessons

Go from top to bottom. Later lessons use what came before.

### Values

| | Lesson | What it covers |
|---|---|---|
| 01 | [Hello, world](Lessons/01-HelloWorld.playground) | `print`, comments |
| 02 | [Variables and constants](Lessons/02-Variables.playground) | `var`, `let`, types |
| 03 | [Numbers](Lessons/03-Numbers.playground) | `Int`, `Double`, `Float`, arithmetic |
| 04 | [Strings](Lessons/04-Strings.playground) | Interpolation, many lines, comparing |
| 05 | [Working with strings](Lessons/05-StringsInDepth.playground) | Parts of a text, characters, Foundation |
| 06 | [Booleans](Lessons/06-Booleans.playground) | `&&`, `\|\|`, `!` |
| 07 | [Converting types](Lessons/07-ConvertingTypes.playground) | Numbers, texts and other bases |

### Collections

| | Lesson | What it covers |
|---|---|---|
| 08 | [Arrays](Lessons/08-Arrays.playground) | Add, remove, sort, slice |
| 09 | [Dictionaries](Lessons/09-Dictionaries.playground) | Keys and values, counting |
| 10 | [Sets](Lessons/10-Sets.playground) | Unique values, comparing groups |

### Control flow

| | Lesson | What it covers |
|---|---|---|
| 11 | [If and else](Lessons/11-IfElse.playground) | `if`, `guard`, the short form |
| 12 | [Switch](Lessons/12-SwitchCase.playground) | Ranges, tuples, `where` |
| 13 | [For loops](Lessons/13-ForLoop.playground) | Ranges, `stride`, `enumerated` |
| 14 | [While loops](Lessons/14-WhileLoop.playground) | `while`, `repeat`, labels |

### Functions

| | Lesson | What it covers |
|---|---|---|
| 15 | [Functions](Lessons/15-Functions.playground) | Labels, default values, tuples, `inout` |
| 16 | [Closures](Lessons/16-Closures.playground) | `map`, `filter`, `reduce`, capturing |

### Optionals

| | Lesson | What it covers |
|---|---|---|
| 17 | [Optionals](Lessons/17-Optionals.playground) | `if let`, `guard let`, `??` |
| 18 | [Working with optionals](Lessons/18-OptionalsInDepth.playground) | Chaining, `map`, `compactMap` |

### Types of your own

| | Lesson | What it covers |
|---|---|---|
| 19 | [Enumerations](Lessons/19-Enumerations.playground) | Raw and associated values |
| 20 | [Structures](Lessons/20-Structures.playground) | Value types, `Equatable` |
| 21 | [Classes](Lessons/21-Classes.playground) | References, inheritance, `deinit` |
| 22 | [Struct or class?](Lessons/22-StructsVsClasses.playground) | Which one to take, `weak` |
| 23 | [Properties](Lessons/23-Properties.playground) | Computed, `didSet`, `lazy`, `static` |
| 24 | [Methods](Lessons/24-Methods.playground) | `mutating`, `static`, `subscript` |
| 25 | [Extensions](Lessons/25-Extensions.playground) | New features for existing types |
| 26 | [Protocols](Lessons/26-Protocols.playground) | Requirements, `any`, `Comparable` |
| 27 | [Generics](Lessons/27-Generics.playground) | Generic functions and types, `some` |
| 28 | [Type casting](Lessons/28-TypeCasting.playground) | `is`, `as?`, `Any` |

### Errors and concurrency

| | Lesson | What it covers |
|---|---|---|
| 29 | [Errors](Lessons/29-ErrorHandling.playground) | `throws`, `do`, `catch`, `defer` |
| 30 | [Async and await](Lessons/30-Concurrency.playground) | `async`, `await`, task groups, actors |

### Examples

| | Lesson | What it covers |
|---|---|---|
| 31 | [Calculator](Lessons/31-Calculator.playground) | Enums, optionals, `switch` |
| 32 | [Find my age](Lessons/32-FindMyAge.playground) | Dates and calendars |
| 33 | [Prime numbers](Lessons/33-PrimeNumber.playground) | Loops, extensions, an algorithm |

## Apps

| Cat Years | How Many Fingers |
|:---:|:---:|
| <img src="docs/screenshots/cat-years.png" alt="Cat Years" width="260"> | <img src="docs/screenshots/how-many-fingers.png" alt="How Many Fingers" width="260"> |
| [How old is your cat](Apps/CatYears) in human years? State, a stepper and an animation. | [Guess the number](Apps/HowManyFingers). The rules of the game are a struct, away from the screen. |

Open the `.xcodeproj` in the folder of the app, pick a simulator with iOS 17 or newer and press Run.

## Check the lessons

```bash
scripts/check-lessons.sh           # all of them
scripts/check-lessons.sh Closures  # only one
```

## Where to go next

- [The Swift Programming Language](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/), the official book
- [Develop in Swift](https://developer.apple.com/tutorials/develop-in-swift/), Apple's tutorials for apps
- [iOSProjects](https://github.com/halilozel1903/iOSProjects), 65 small UIKit apps with one topic each

## Contributing

Issues and pull requests are welcome, from a typo to a new lesson. Run `scripts/check-lessons.sh` before you send a pull request.

If this repository helps you, you can [buy me a coffee](https://www.buymeacoffee.com/halilozel1903).

## License

[MIT](LICENSE)
