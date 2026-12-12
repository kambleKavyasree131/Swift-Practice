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
class ScreenController {
    var onFinish: (() -> Void)?
    
    func configure() {
        onFinish = { [weak self] in
            self?.finish()
        }
    }
    func finish() {
        print("Finished")
    }
}
//-------Closure syntax-----------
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
