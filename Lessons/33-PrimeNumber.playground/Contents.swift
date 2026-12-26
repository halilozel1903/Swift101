//: # Example: prime numbers
//: Uses functions, loops and an extension. It stops at the square root, because a larger divisor always has a smaller partner.
extension Int {
    var isPrime: Bool {
        guard self > 1 else { return false }
        var divisor = 2
        while divisor <= self / divisor {
            if isMultiple(of: divisor) { return false }
            divisor += 1
        }
        return true
    }
}
print(1.isPrime, 2.isPrime, 17.isPrime, 91.isPrime)
//> false true true false
print((1...50).filter(\.isPrime))
//> [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47]

//: The sieve finds all primes up to a number much faster. It crosses out the multiples.
func primes(upTo limit: Int) -> [Int] {
    guard limit > 1 else { return [] }
    var isCandidate = Array(repeating: true, count: limit + 1)
    for number in 2...limit where isCandidate[number] && number <= limit / number {
        for multiple in stride(from: number * number, through: limit, by: number) {
            isCandidate[multiple] = false
        }
    }
    return (2...limit).filter { isCandidate[$0] }
}
print(primes(upTo: 30), primes(upTo: 10_000).count)
//> [2, 3, 5, 7, 11, 13, 17, 19, 23, 29] 1229
