//: # Errors
//: An error is a type of its own, mostly an enum.
enum BankError: Error {
    case notEnoughMoney(missing: Int)
    case accountClosed
}

//: `throws` says that a function can fail.
struct Account {
    var balance: Int
    var isClosed = false

    mutating func withdraw(_ amount: Int) throws {
        guard !isClosed else { throw BankError.accountClosed }
        guard amount <= balance else { throw BankError.notEnoughMoney(missing: amount - balance) }
        balance -= amount
    }
}

//: `do` runs code that can fail, and `catch` gets the error.
var account = Account(balance: 100)
do {
    try account.withdraw(30)
    print(account.balance)
    try account.withdraw(100)
    print("This line never runs")
} catch BankError.notEnoughMoney(let missing) {
    print("\(missing) too little")
} catch {
    print("Another error: \(error)")
}
//> 70
//> 30 too little

//: `try?` turns an error into `nil`.
account.isClosed = true
print((try? account.withdraw(1)) == nil)
//> true

//: `defer` runs at the end, whatever happens.
func readFile() throws {
    print("open")
    defer { print("close") }
    throw BankError.accountClosed
}
try? readFile()
//> open
//> close
