//: # Async and await
//: An `async` function can wait without stopping everything else.
func loadPrice(of product: String) async throws -> Int {
    try await Task.sleep(for: .milliseconds(100))
    return product.count * 10
}

let price = try await loadPrice(of: "tea")
print(price)
//> 30

//: `async let` starts two at the same time.
async let coffee = loadPrice(of: "coffee")
async let cake = loadPrice(of: "cake")
print(try await coffee + cake)
//> 100

//: A task group starts as many as you like.
let prices = try await withThrowingTaskGroup(of: (String, Int).self) { group in
    for product in ["tea", "juice", "water"] {
        group.addTask { (product, try await loadPrice(of: product)) }
    }
    var prices: [String: Int] = [:]
    for try await (product, price) in group {
        prices[product] = price
    }
    return prices
}
print(prices.keys.sorted(), prices.values.reduce(0, +))
//> ["juice", "tea", "water"] 130

//: An actor lets only one task in at a time, so its values stay correct.
actor Counter {
    private(set) var value = 0
    func add() { value += 1 }
}
let counter = Counter()
await withTaskGroup(of: Void.self) { group in
    for _ in 1...1000 {
        group.addTask { await counter.add() }
    }
}
print(await counter.value)
//> 1000
