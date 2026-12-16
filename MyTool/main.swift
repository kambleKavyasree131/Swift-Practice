let bank = AccountManager()
    var isRunning = true

    while isRunning {
        print("Enter your choice:")
            guard let choice = readLine(),
                  let option = Int(choice) else {
                print("Invalid menu choice!")
                continue
            }
    switch option {
    case 1:
        print("Enter account holder name:")
        guard let name = readLine() else {
            print("Invalid name!")
            continue
        }
        print("Enter account number:")
        guard let number = Int(readLine() ?? "") else {
            print("Invalid account number!")
            continue
        }
        print("Enter initial deposit:")
        guard let amount = Double(readLine() ?? "") else {
            print("Invalid amount!")
            continue
        }
        print("Select account type:")
        print("1.Savings Account")
        print("2.Current Account")
        
        guard let type = Int(readLine() ?? "") else {
            print("Invalid account type")
            continue
        }
        let accountType: AccountType
        switch type {
        case 1:
            accountType = .savings
        case 2:
            accountType = .current
        default:
            print("Invalid account type!")
            continue
        }
        performTransaction(operation: {
            try bank.createAccount(name: name,
                                   accountNumber: number,
                                   initialDeposit: amount,
                                   accountType: accountType)
        }, completion: { success in
            if success { print("Welcome,\(name)") }
        })
    case 2:
        print("Enter account number:")
        if let number = Int(readLine()!) {
            bank.displayAccount(number)
        } else {
            print("Invalid account number!")
        }
    case 3:
        print("Enter account number:")
        guard let number = Int(readLine()! ) else {
            print("Invalid account number!")
            continue
        }
        print("Enter deposit amount:")
        guard let amount = Double(readLine()!) else {
            print("Invalid amount!")
            continue
        }
        performTransaction(operation: {
            try bank.depositMoney(accountNumber: number, amount: amount)
        }, completion: { success in
            if success { print("Transaction completed.") }
        })
    case 4:
        print("Enter account number:")
        guard let number = Int(readLine()!) else {
            print("Invalid account number!")
            continue
        }
        print("Enter withdrawal amount:")
        guard let amount = Double(readLine()!) else {
            print("Invalid amount!")
            continue
        }
        performTransaction(operation: {
            try bank.withdrawMoney(accountNumber: number, amount: amount)
        }, completion: { success in
            if success { print("Transaction completed.") }
        })
    case 5:
        print("Enter sender account number:")
        
        guard let sender = Int(readLine()!) else {
            print("Invalid account number!")
            continue
        }
        print("Enter receiver account number:")
        guard let receiver = Int(readLine()!) else {
            print("Invalid account number!")
            continue
        }
        print("Enter transfer amount:")
        guard let amount = Double(readLine()!) else {
            print("Invalid amount!")
            continue
        }
        performTransaction(operation: {
            try bank.transferMoney(from: sender, to: receiver, amount: amount)
        }, completion: { success in
            if success { print("Money transferred successfully!") }
        })
    case 6:
        bank.displayAllAccounts()
    case 7:
        isRunning = false
        print("Thank you for using our banking application!")
    case 8:
        print("Enter account number:")
        guard let number = Int(readLine() ?? "") else {
            print("Invalid Account Number!")
            continue
        }
        if let account = bank.findAccount(number){
            account.displayTransactionHistory()
        }else {
            print("Account not found")
        }
    default:
        print("Invalid choice!")
    }
}

//-------------------------------------
//var names :[String] = ["Amit","Rahul","kavya","raghu"]
//names.append("ram")
//names.insert("janu", at: 3)
//names[1]="mahi"
//print(names)
//
//var charCount: [Int] = []
//for name in names {
//    charCount.append(name.count)
//}
//print(charCount)
//---------set-----------------
//var numbers : Set<Int> = [1,2,1,8,53]
//numbers.insert(78)
//let res = numbers.remove(1)
//print(numbers.contains(8))
//print(res) // unwrap optional to get the value
//print(numbers)
//-------------------dictionary--------------
//var students = ["rahul": 84, "kavya": 90, "raghu":97]
//print(students["raghu"]!)
//students["priya"]=90
//students["janu"]=100
//print(students)
//students.removeValue(forKey: "priya")
//print(students)
//print(students.keys)
//print(students.values)
//print(students.count)
//print(students.isEmpty)
//-----------------------------------
//var students:[String:[String: Int]] = [:]
//[students["Pavan"] = [
//    "Maths":90,
//    "Physics":87,
//    "English":92
//],
//students["Kavya"] = [
//    "Maths":90,
//    "Physics":87,
//    "English":92
//]
// ]
//
//func calculateTotalMarks(students: [String:[String:Int]]) {
//    for(name,subjects) in students {
//        let total = subjects.values.reduce(0,+)
//        print("\(name): \(total)")
//    }
//}
//print(students)
//calculateTotalMarks(students: students)
// write a function which accepts this collection which accepts total marks against each student

//let numbers = [9,-1,8,0]
//func closureSort (first : Int , second : Int ) -> Bool { return first > second }
//let sortedArray = numbers.sorted(by: closureSort)
//
//print(sortedArray)
//----------------------------------------------
//let array2 = [2,5,9,3]
//let sortedArray2 = array2.sorted(by: {$0 > $1})
//print(sortedArray2)
//let multiplied = sortedArray2.map({$0*2})
//print(multiplied)
//let num = sortedArray2.count
//print(num)
//let checknum = sortedArray2.filter({$0 > 4})
//print(checknum)
//----------------------------------------------
//struct User {
//    var name : String
//    var age : Int
//    
//    func greet() -> String {
//        return "Hello,\(name)!"
//    }
//    mutating func celebrateBirthday() -> String{
//        age += 1
//        return "Age is now \(age)."
//    }
//}
//var user1 = User(name: "Kavya", age: 22)
//print(user1.greet())
//print(user1.celebrateBirthday())

//--------------Enums-----------------
//enum TaskPriority: String, CaseIterable,Identifiable {
//    case low = "Low"
//    case medium = "Medium"
//    case high = "High"
//    var id: String {
//        rawValue
//    }
//}

//-------------struct and classes----------------
//struct TaskDraft {
//    var title: String
//}
//var a = TaskDraft(title: "Read")
//var b = a
//b.title = "write"
//print(a.title)
//print(b.title)

//final class Session {
//    var username = "Sam"
//}
//let first = Session()
//let second = first
//second.username = "Lee"
//print(first.username)

//---------Extensions-----------------
//import Foundation
//extension String {
//    var trimmed: String {
//        trimmingCharacters(in: .whitespacesAndNewlines)
//    }
//    var isBlank: Bool {
//        trimmed.isEmpty
//    }
//}
//let message = "Swift is fun"
//print(message.trimmed)
//print("  ".isBlank)
//------------------------------
//extension Int {
//    var isEven: Bool { self % 2 == 0 }
//    
//    func squared() -> Int {
//        self * self
//    }
//}
//print(8.isEven)
//print(5.squared())
//
//extension Array where Element == Int {
//    var total: Int {
//        reduce(0 , +)
//    }
//}
//print([2,4,6].total)
//----------------Error Handling---------------------
//enum BankError: Error {
//    case invalidAmount
//    case insufficientFunds
//}
//struct Wallet {
//    var balance: Double
//    
//        mutating func withdraw(amount: Double) throws {
//        guard amount > 0 else {
//            throw BankError.invalidAmount
//        }
//        guard amount <= balance else {
//            throw BankError.insufficientFunds
//        }
//        balance -= amount
//    }
//}
//var wallet = Wallet(balance: 1000)
//
//do {
//    try wallet.withdraw(amount: 300)
//    print("Remaining: \(wallet.balance)")
//}catch BankError.invalidAmount {
//    print("Enter an amount greater than zero")
//}catch BankError.insufficientFunds {
//    print("Not enough balance")
//}catch {
//    print("Unexpected error: \(error)")
//}
//-------------------------------------------
//enum TaskError: Error {
//     case emptyTitle
//     case invalidTitle
//}
//func validate(title: String) throws {
//    guard !title.trimmingCha else{
//        throw TaskError.emptyTitle
//    }
//    guard !title.contains(where: {$0.isNumber}) else {
//        throw TaskError.invalidTitle
//    }
//}
//do {
//    try validate(title: "Swift Programming123")
//}catch {
//    print("Could not save: \(error)")
//}
//do {
//    try validate(title: "swift123")
//}catch {
//    print("Could not find: \(error)")
//}
//--------------------------
//let numbers = [1,2,3,4,5,6]
//
//let doubled = numbers.map{number in number * 2 }
//let evens = numbers.filter{ $0.isMultiple(of: 2)}
//let total = numbers.reduce(0) { partial, value in partial + value }
//
//print(doubled)
//print(evens)
//print(total)
//-------------------------------------
//func calculate( a: Int, b: Int, using operation: (Int, Int) -> Int) -> Int {
//    operation(a,b)
//}
//
//let product = calculate(a: 6,b: 7) { $0 * $1 }
//print(product)
//
//var savedCompletion: (() -> Void)?
//
//func register(Completion: @escaping () -> Void) {
//    savedCompletion = Completion
//}
//
//register {
//    print("This runs later")
//}
//savedCompletion?()
//----------------------------------------
//class ScreenController {
//    var onFinish: (() -> Void)?
//    
//    func configure() {
//        onFinish = { [weak self] in
//            self?.finish()
//        }
//    }
//    func finish() {
//        print("Finished")
//    }
//}
//-------Closure syntax-----------
//let titles = ["email", "plan", "study"]
//let upper = titles.map { $0.uppercased() }
//let longer = titles.filter { $0.count > 4 }
//print(upper)
//print(longer)
//let add:(Int,Int) -> Int = {a,b in return a + b }
//print(add(4,6))
//
//let add2: ([Int]) -> Int = { arr in var sum : Int = 0;
//    for num in arr{
//        sum += num
//    }
//    return sum
//}
//let arr = [2,4,6,8]
//print(add2(arr))
//--------------------------
//-----------Extensions------------
//extension String {
//    var wordCount: Int {
//        split{$0.isWhitespace}.count
//    }
//}
//let note = "Swift reads clearly"
//print(note.wordCount)
//--------Error Handling-------------
//enum InputError : Error {case negative}
//func squareRootInput(_ value : Int) throws -> Int {
//    guard value >= 0 else {throw InputError.negative}
//    return value
//}
//do {
//    let result = try squareRootInput(-3)
//    print(result)
//}catch InputError.negative {
//    print("Enter zero or a positive number")
//}catch{
//    print("Unexpected error: \(error)")
//}
//
//let positive = try! squareRootInput(3)
//print(positive)


//-------------Closures--------------
//import Foundation
//let names=["Mina","Bo","kai"]
//let sorted=names.sorted{left,right in left.count < right.count
//}
//let charSorted = names.sorted{$0.localizedStandardCompare($1) == .orderedAscending
//}
//print(sorted)
//print(charSorted)

//-------------------------
//protocol Summarizable {
//    var summary: String{get}
//    var value: Int{get}
//}
//struct Book:Summarizable {
//    let title:String
//    var summary:String{"Book:\(title)"}
//    var value = 12
//}
//var details = Book(title: "Ramayan")
//print(details.title)

//----------Lab4-------------
//protocol Summarizable {
//    var summary:String{
//        get
//    }
//}
//enum ReadingState {
//    case planned
//    case reading(page: Int)
//    case finished
//}
//struct Book:Summarizable {
//    let title:String
//    let state:ReadingState
//    var summary: String{
//        "\(title):\(state)"
//    }
//}
//let book = Book(title: "Ramayan", state: .finished)
//print(book.summary)


//------------Lab3-----------
//struct progress {
//    var pages = 0
//    var quantity : Int = 2
//}
//var first = progress()
//var second = first
//second = first
//second.pages = 10
//print(first.pages,second.pages)
//print(first.quantity,second.quantity)
//class Session {var pages = 0,quantity=8}
//let a=Session()
//let b=a
//b.pages = 10
//print(a.pages,b.pages)
//print(a.quantity,b.quantity)
//----------------------------
//struct Student{
//    var name:String
//    var marks:Int
//    
//    init(name: String, marks: Int) {
//        self.name = name
//        self.marks = marks
//    }
//    
//    init(name: String){
//        self.name = name
//        self.marks = 50
//    }
//    
//    func result() -> String {
//        marks >= 40 ? "Pass" : "Fail"
//    }
//}
//var res = Student(name: "kavya", marks: 65)
//print(res.result())
//var kavya = Student(name : "kavya")


//--------------------------------
//class BankAccount {
//    let holder:String
//    var balance:Double
//    
//    init(holder: String, balance: Double) {
//        self.holder = holder
//        self.balance = balance
//    }
//    
//    func deposit(amount:Double){
//        guard amount > 0 else { return }
//        balance += amount
//    }
//    func deposit(amount:Double){
//        if ( amount > 0 ){
//            balance -= amount
//        } else {
//            return
//        }
//    }
//}
//var res = BankAccount(holder: "Kavya", balance: 10000.0)
//print(res.balance)
//res.deposit(amount: 2000.0)


//---------------Lab2---------
//let rawRating: String? = "5"
//
//if let text = rawRating,let rating = Int(text){
//    print("Rating: \(rating) stars")
//}else{
//        print("Rating is missing or invalid")
//        }
//
//let fallback = rawRating ?? "No rating"
//print(fallback)
    
    

//--------------Lab1-------------
//let reader="Mira"
//
//var pagesRead = 25
//
//pagesRead += 8
//
//let dailyGoal = 25
//
//let goalMet = pagesRead >= dailyGoal
//
//print("Reader: \(reader)")
//print("DailyGoal: \(dailyGoal)")
//print("goalMet: \(goalMet)")
