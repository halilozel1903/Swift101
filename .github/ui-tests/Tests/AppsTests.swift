import XCTest

final class AppsTests: AppTestCase {
    func testCatYears() throws {
        open("CatYears", expecting: "28 human years")
        app.steppers.buttons["Increment"].firstMatch.tap()
        expect("32 human years")
        for _ in 1...3 { app.steppers.buttons["Decrement"].firstMatch.tap() }
        expect("15 human years")
        for _ in 1...6 { app.steppers.buttons["Increment"].firstMatch.tap() }
        expect("44 human years")
        expect("Adult")
        try screenshot("cat-years")
    }

    func testHowManyFingers() throws {
        open("HowManyFingers", expecting: "How many fingers am I holding up?")
        expect("0 wins in 0 rounds")
        // Six numbers, so one of 60 guesses is right almost certainly.
        for round in 1...60 {
            tap("3")
            expect(round == 1 ? "in 1 round" : "in \(round) rounds")
            // The second guess of a round doesn't count.
            tap("4")
            if app.staticTexts["Right, it was 3!"].exists {
                try screenshot("how-many-fingers")
                return
            }
            expect("No, it was")
            tap("Next round")
        }
        XCTFail("3 was never right")
    }
}
