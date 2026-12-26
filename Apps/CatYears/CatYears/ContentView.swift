import SwiftUI

struct ContentView: View {
    /// SwiftUI draws the screen again whenever this value changes.
    @State private var age = CatAge(years: 3)

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Image(systemName: "cat.fill")
                    .font(.system(size: 120))
                    .foregroundStyle(.orange)
                    .accessibilityHidden(true)
                Text("\(age.humanYears) human years")
                    .font(.largeTitle.bold())
                    .contentTransition(.numericText())
                Text(age.stage)
                    .font(.title2)
                    .foregroundStyle(.secondary)
                Stepper("Your cat is \(age.years) years old", value: $age.years, in: 1...25)
                    .padding()
                    .background(.quaternary, in: .rect(cornerRadius: 16))
            }
            .padding()
            .animation(.default, value: age.years)
            .navigationTitle("Cat Years")
        }
    }
}

#Preview {
    ContentView()
}
