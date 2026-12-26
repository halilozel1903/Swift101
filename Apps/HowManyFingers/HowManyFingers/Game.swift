/// The phone holds up some fingers, and the player guesses how many.
struct Game {
    static let choices = 0...5

    private(set) var answer = Int.random(in: choices)
    private(set) var guess: Int?
    private(set) var wins = 0
    private(set) var rounds = 0

    var isCorrect: Bool { guess == answer }

    /// Only the first guess of a round counts.
    mutating func guess(_ number: Int) {
        guard guess == nil else { return }
        guess = number
        rounds += 1
        if isCorrect { wins += 1 }
    }

    mutating func startNextRound() {
        guess = nil
        answer = Int.random(in: Self.choices)
    }
}
