/// The age of a cat, and what it means for a person.
///
/// A cat grows up fast: its first year counts as 15 and its second as 9. After that, each year counts as 4.
struct CatAge {
    var years: Int

    var humanYears: Int {
        switch years {
        case ..<1: 0
        case 1: 15
        default: 24 + (years - 2) * 4
        }
    }

    var stage: String {
        switch years {
        case ..<1: "Kitten"
        case 1...6: "Young adult"
        case 7...10: "Adult"
        default: "Senior"
        }
    }
}
