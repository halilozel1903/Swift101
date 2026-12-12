# Swift 101 Tutorial 📱

[![CI](https://github.com/halilozel1903/Swift101/actions/workflows/ci.yml/badge.svg)](https://github.com/halilozel1903/Swift101/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-green)](LICENSE)
![Swift](https://img.shields.io/badge/Swift-6-F05138?logo=swift&logoColor=white)
![Playgrounds](https://img.shields.io/badge/playgrounds-30-blue)

![Screenshot](https://i.pinimg.com/originals/9d/94/a5/9d94a53738b84d6c0e5ab094bcfe2af1.png)

A beginner-friendly path through **Swift 6**: 30 short playgrounds that each cover one language topic, plus two small iOS apps that put the basics to use. Every example is small enough to read in a few minutes and runs on its own.

## What you'll learn 🎯

- Values and types: variables, constants, strings, numbers, booleans, type casting and conversion
- Collections: arrays, dictionaries and sets
- Control flow: `if`/`else`, `switch`, `for` and `while` loops
- Functions, classes, structures, enumerations and methods
- Optionals and safe unwrapping

Swift itself runs on iPhone, iPad, Mac, Apple TV, Apple Watch, Linux, Windows, servers and WebAssembly, so these basics carry over to all of them.

## Requirements 📋

- Xcode 16 or newer (Swift 6 toolchain) to open the playgrounds and the sample apps
- Or any Swift 6 toolchain from [swift.org](https://www.swift.org/install/) to run the playgrounds from the terminal
- The sample apps target iOS 15.0 or newer

## Project Topics 🏆

- [Hello World](HelloWorld.playground)
- [Variables](Variables.playground)
- [Var vs Let](VarVSLet.playground)
- [String Methods 1](String.playground)
- [String Methods 2](StringExample.playground)
- [Int, Float and Double](Int%26Double%26Float.playground)
- [Boolean](Boolean.playground)
- [Arrays](Arrays.playground)
- [Dictionaries](Dictionaries.playground)
- [While Loop](WhileLoop.playground)
- [For Loop](ForLoop.playground)
- [If, Else](IfElse.playground)
- [Switch Case](SwitchCase.playground)
- [Functions](Function.playground)
- [Classes](Classes.playground)
- [Optionals](Optionals.playground)
- [Sets](Sets.playground)
- [Enumerations](Enumerations.playground)
- [Methods](Methods.playground)
- [Structures](Structures.playground)
- [Type Casting](TypeCasting.playground)
- [Convert Data Types](ConvertDataTypes.playground)

## Swift 101 - Sample Applications 🧑🏻‍💻 👨🏻‍💻

- [Calculator](Calculator.playground)
- [Find My Age](FindMyAge.playground)
- [Prime Number](PrimeNumber.playground)
- [How Many Fingers](HowManyFingers)
- [Find Cats Age](CatYearsFind)
- [Classes & Objects](Classes%26Objects.playground)
- [Optionals Masterclass](Optional.playground)
- [For Loops](ForLoops.playground)
- [While Loops](While%20Loops.playground)
- [String Manipulating](StringManipulating.playground)

## Running the examples ▶️

- Open any `.playground` directory in Xcode to run the lesson interactively.
- Open `HowManyFingers/HowManyFingers.xcodeproj` or `CatYearsFind/CatYearsFind.xcodeproj` in Xcode to run the sample iOS apps.
- The playground examples use `Foundation` instead of `UIKit`, so the language-only samples can also be checked by the Swift command-line tool.
- To run every playground from the terminal at once: `scripts/run-playgrounds.sh`. GitHub Actions runs the same script and builds the two sample apps on every push.

## Resources 📚

1. [The Swift Programming Language](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/)
2. [Install Swift](https://www.swift.org/install/)
3. [Swift.org Documentation](https://www.swift.org/documentation/)
4. [Swift Package Manager](https://www.swift.org/documentation/package-manager/)
5. [Swift Evolution](https://www.swift.org/swift-evolution/)

## Contributing 🤝

Issues and pull requests are welcome, from typo fixes to new lessons. Please run `scripts/run-playgrounds.sh` before you send a pull request so every playground still compiles.

## Donation 💸

If this project helps you, you can buy me a cup of coffee. ☕

[![Buy Me A Coffee](https://www.buymeacoffee.com/assets/img/custom_images/orange_img.png)](https://www.buymeacoffee.com/halilozel1903)

## License 💁🏻‍♂️

Released under the [MIT License](LICENSE).

```text
MIT License

Copyright (c) 2026 Halil OZEL

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```
