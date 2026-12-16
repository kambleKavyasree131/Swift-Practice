
import Foundation
// 1. Custom banking errors
enum BankingError: Error {
    case accountNotFound
    case invalidAmount
    case insufficientBalance
    case accountAlreadyExists
    case sameAccountTransfer
    case minimumBalanceNotMaintained
}
// Account Type
enum AccountType {
    case savings
    case current
}
let type = AccountType.savings
// Transaction Type
enum TransactionType {
    case deposit
    case withdrawal
    case transfer
}
struct Transaction {
    let id: UUID
    let type: TransactionType
    let amount: Double
    let date: Date
}

// 2. Protocol describing account behavior
protocol AccountOperations {
    func deposit(_ amount: Double) throws
    func withdraw(_ amount: Double) throws
    func displayDetails()
}
// 3. Account class
class BankAccount: AccountOperations {
    let accountNumber: Int
    let accountHolder: String
    private(set) var balance: Double
    private(set) var transactionHistory : [Transaction] = []
    var overdraftLimit: Double{
        0
    }
    
    init(accountNumber: Int, accountHolder: String, balance: Double) {
        self.accountNumber = accountNumber
        self.accountHolder = accountHolder
        self.balance = balance
    }
func deposit(_ amount: Double) throws {
    guard amount > 0 else {
        throw BankingError.invalidAmount
    }
    balance += amount
    transactionHistory.append( Transaction (id: UUID() ,
                                            type: .deposit,
                                            amount: amount,
                                            date: Date()
                                           )
                                )
}
func withdraw(_ amount: Double) throws {
    guard amount > 0 else {
        throw BankingError.invalidAmount
    }
    guard amount <= balance + overdraftLimit else {
        throw BankingError.insufficientBalance
    }
    balance -= amount
    
    transactionHistory.append(Transaction (id: UUID(),
                                           type: .withdrawal,
                                           amount: amount,
                                           date: Date())
                              )
}
func displayTransactionHistory() {
        print("\n-----Transaction History-------")
    if transactionHistory.isEmpty {
        print("No transactions found.")
        return
    }
    let formatter = DateFormatter()
    formatter.dateFormat = "dd-MM-yyyy HH:mm:ss"
    
    for transaction in transactionHistory {
        print("Transaction ID: \(transaction.id)")
        print("Type: \(transaction.type)")
        print("Amount: \(transaction.amount.currency)")
        print("Date: \(formatter.string(from:transaction.date))")
        
        print("------------------------")
    }
}
func displayDetails() {
    print("--------------------------------")
    print("Account Number : \(accountNumber)")
    print("Account Holder : \(accountHolder)")
    print("Balance : \(balance.currency)")
    print("--------------------------------")
    }
    deinit {
        print("Account \(accountNumber) released from memory")
    }
}
class SavingsAccount: BankAccount {
    let interestRate: Double
    let minimumBalance:Double
    
    init(accountNumber: Int,
         accontHolder: String,
         balance: Double,
         interestRate: Double,
         minimumBalance: Double) {
        
        self.interestRate = interestRate
        self.minimumBalance = minimumBalance
        
        super.init(accountNumber: accountNumber,
                   accountHolder: accontHolder,
                   balance: balance)
    }
    override func withdraw(_ amount: Double) throws {
        guard amount > 0 else {
            throw BankingError.invalidAmount
        }
        guard balance - amount >= minimumBalance else {
            throw BankingError.minimumBalanceNotMaintained
        }
        try super.withdraw(amount)
    }
    override func displayDetails() {
        print("Account Type: Savings")
        print("Interest Rate: \(interestRate)%")
        print("Minimum Balance: \(minimumBalance.currency)")
    }
}
class CurrentAccount: BankAccount {
    let allowedOverdraft:Double
    
    override var overdraftLimit: Double {
        allowedOverdraft
    }
    init (accountNumber: Int,
          accountHolder: String,
          balance: Double,
          allowedOverdraft:Double)
    {
        self.allowedOverdraft = allowedOverdraft
        
        super.init(accountNumber: accountNumber,
                   accountHolder: accountHolder,
                   balance: balance)
    }
    override func displayDetails() {
        super.displayDetails()
        print("Account Type: Current")
        print("Overdraft Limit: \(allowedOverdraft.currency)")
    }
}
// 4. Extension for currency formatting
extension Double {
    var currency: String {
        String(format: "₹%.2f", self)
    }
}
// 5. Account manager
class AccountManager {
    private var accounts: [Int: BankAccount] = [:]
    
    func createAccount(name: String,
                       accountNumber: Int,
                       initialDeposit: Double,
                       accountType: AccountType) throws {
        guard accounts[accountNumber] == nil else {
            throw BankingError.accountAlreadyExists
    }
    guard initialDeposit >= 0 else {
        throw BankingError.invalidAmount
    }
        let account: BankAccount
        switch accountType {
        case .savings:
            guard initialDeposit >= 1000 else {
                throw BankingError.invalidAmount
            }
            account = SavingsAccount (accountNumber: accountNumber,
                                     accontHolder: name,
                                     balance: initialDeposit,
                                     interestRate: 4.0,
                                      minimumBalance: 1000 )
        case .current:
            account = CurrentAccount (accountNumber: accountNumber, accountHolder: name, balance: initialDeposit, allowedOverdraft: 5000 )
        }
        accounts[accountNumber] = account
        
        print("Account created Successfully!")
    }
    func findAccount(_ accountNumber: Int) -> BankAccount? {
        accounts[accountNumber]
        }
    func depositMoney(accountNumber: Int, amount: Double) throws {
        guard let account = findAccount(accountNumber) else {
            throw BankingError.accountNotFound
        }
    try account.deposit(amount)
        print("Deposit successful! New balance: \(account.balance.currency)")
        }
    func withdrawMoney(accountNumber: Int, amount: Double) throws {
        guard let account = findAccount(accountNumber) else {
            throw BankingError.accountNotFound
        }
    try account.withdraw(amount)
        print("Withdrawal successful! Remaining balance: \(account.balance.currency)")
    }
    func transferMoney(from senderNumber: Int, to receiverNumber: Int,amount: Double) throws {
        guard senderNumber != receiverNumber else {
            throw BankingError.sameAccountTransfer
        }
        guard let sender = findAccount(senderNumber),
            let receiver = findAccount(receiverNumber) else {
                throw BankingError.accountNotFound
        }
        guard amount > 0 else {
            throw BankingError.invalidAmount
        }
        guard sender.balance + sender.overdraftLimit >= amount else {
            throw BankingError.insufficientBalance
        }
    // Validate before changing either account.
    try sender.withdraw(amount)
    try receiver.deposit(amount)
    print("Transfer successful!")
}
func displayAccount(_ accountNumber: Int) {
    guard let account = findAccount(accountNumber) else {
        print("Account not found!")
        return
    }
    account.displayDetails()
}
func displayAllAccounts() {
    guard !accounts.isEmpty else {
        print("No accounts available")
        return
    }
    print("\nACCOUNT NUMBER NAME BALANCE")
        for account in accounts.values.sorted(by:{$0.accountNumber<$1.accountNumber}) {
        print("\(account.accountNumber) \(account.accountHolder) \(account.balance.currency)")
        }
    }
}
    // 6. Closure-based transaction wrapper
func performTransaction(
    operation: () throws -> Void,
    completion: (Bool) -> Void
    ) {
do {
    try operation()
        completion(true)
} catch {
    printError(error)
    completion(false)
    }
}
// 7. Convert errors into readable messages
func printError(_ error: Error) {
    switch error {
        case BankingError.accountNotFound:
        print("Error: Account not found!")
        case BankingError.invalidAmount:
        print("Error: Invalid amount!")
        case BankingError.insufficientBalance:
        print("Error: Insufficient balance!")
        case BankingError.minimumBalanceNotMaintained:
        print("Error: Minimum balance of Rs.1000 must be maintained")
        case BankingError.accountAlreadyExists:
        print("Error: Account already exists!")
        case BankingError.sameAccountTransfer:
        print("Error: Cannot transfer to the same account!")
        
    default:
        print("Unexpected error!")
    }
}

