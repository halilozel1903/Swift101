import SwiftUI

struct ContentView: View {
    @State private var game = Game()

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Image(systemName: game.guess == nil ? "hand.raised.slash.fill" : "hand.raised.fill")
                    .font(.system(size: 100))
                    .foregroundStyle(.tint)
                    .accessibilityHidden(true)
                Text(message)
                    .font(.title.bold())
                    .multilineTextAlignment(.center)
                LazyVGrid(columns: Array(repeating: GridItem(), count: 3)) {
                    ForEach(Game.choices, id: \.self) { number in
                        Button("\(number)") { game.guess(number) }
                            .font(.title)
                            .buttonStyle(.borderedProminent)
                            .controlSize(.large)
                            .tint(color(of: number))
                    }
                }
                Button("Next round") { game.startNextRound() }
                    .opacity(game.guess == nil ? 0 : 1)
                    .disabled(game.guess == nil)
                Text("^[\(game.wins) win](inflect: true) in ^[\(game.rounds) round](inflect: true)")
                    .foregroundStyle(.secondary)
            }
            .padding()
            .navigationTitle("How Many Fingers?")
        }
    }

    private var message: String {
        if game.guess == nil { return "How many fingers am I holding up?" }
        return game.isCorrect ? "Right, it was \(game.answer)!" : "No, it was \(game.answer)."
    }

    /// After a guess, the right number is green and a wrong guess is red.
    private func color(of number: Int) -> Color {
        guard let guess = game.guess else { return .accentColor }
        if number == game.answer { return .green }
        return number == guess ? .red : .gray
    }
}

#Preview {
    ContentView()
}
