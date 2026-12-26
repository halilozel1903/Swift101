//: # Example: find my age
import Foundation

//: Uses dates from Foundation. The birthday of this year can still be ahead, so subtracting the years is not enough.
func age(bornOn birthday: DateComponents, on day: DateComponents) -> Int? {
    let calendar = Calendar(identifier: .gregorian)
    guard let birth = calendar.date(from: birthday), let date = calendar.date(from: day), birth <= date else { return nil }
    return calendar.dateComponents([.year], from: birth, to: date).year
}

let birthday = DateComponents(year: 1997, month: 6, day: 15)
print(age(bornOn: birthday, on: DateComponents(year: 2026, month: 6, day: 14)) ?? 0)
//> 28
print(age(bornOn: birthday, on: DateComponents(year: 2026, month: 6, day: 15)) ?? 0)
//> 29
print(age(bornOn: birthday, on: DateComponents(year: 1990, month: 1, day: 1)) == nil)
//> true

//: Today
let today = Calendar(identifier: .gregorian).dateComponents([.year, .month, .day], from: .now)
print((age(bornOn: birthday, on: today) ?? 0) >= 29)
//> true
