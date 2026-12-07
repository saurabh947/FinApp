import Foundation
import Combine

/// Hard-coded sample data so the dashboard has something to show.
enum SeedData {
#if LAB
    /// FinApp Lab seeds a longer list instead (see `LabSeedData`).
    static func make() -> [Transaction] { LabSeedData.make() }
#else
    static func make() -> [Transaction] {
        let cal = Calendar(identifier: .gregorian)
        func day(_ d: Int) -> Date {
            cal.date(from: DateComponents(year: 2026, month: 6, day: d)) ?? Date()
        }
        return [
            // Income
            Transaction(id: 1, title: "Monthly Salary", category: .salary, amount: 5200.00, date: day(1), type: .income),
            Transaction(id: 2, title: "Website Project", category: .freelance, amount: 1450.00, date: day(5), type: .income),
            Transaction(id: 3, title: "Dividend Payout", category: .investments, amount: 318.40, date: day(6), type: .income),
            Transaction(id: 4, title: "Birthday Gift", category: .gifts, amount: 200.00, date: day(7), type: .income),
            Transaction(id: 5, title: "Tax Refund", category: .refunds, amount: 540.50, date: day(8), type: .income),
            Transaction(id: 6, title: "Logo Design Gig", category: .freelance, amount: 375.00, date: day(9), type: .income),
            // Expenses
            Transaction(id: 20, title: "Apartment Rent", category: .rent, amount: 1800.00, date: day(1), type: .expense),
            Transaction(id: 21, title: "Weekly Groceries", category: .groceries, amount: 142.30, date: day(2), type: .expense),
            Transaction(id: 22, title: "Electricity Bill", category: .utilities, amount: 96.75, date: day(3), type: .expense),
            Transaction(id: 23, title: "Dinner with Friends", category: .dining, amount: 64.20, date: day(3), type: .expense),
            Transaction(id: 24, title: "Metro Card Top-up", category: .transport, amount: 40.00, date: day(4), type: .expense),
            Transaction(id: 25, title: "New Sneakers", category: .shopping, amount: 119.99, date: day(5), type: .expense),
            Transaction(id: 26, title: "Movie Night", category: .entertainment, amount: 28.50, date: day(6), type: .expense),
            Transaction(id: 27, title: "Pharmacy", category: .health, amount: 33.10, date: day(7), type: .expense),
            Transaction(id: 28, title: "Streaming Plan", category: .subscriptions, amount: 15.99, date: day(7), type: .expense),
            Transaction(id: 29, title: "Coffee Runs", category: .dining, amount: 22.80, date: day(8), type: .expense),
            Transaction(id: 30, title: "Weekly Groceries", category: .groceries, amount: 88.40, date: day(9), type: .expense),
            Transaction(id: 31, title: "Gym Membership", category: .health, amount: 45.00, date: day(9), type: .expense),
            Transaction(id: 32, title: "Internet Bill", category: .utilities, amount: 59.99, date: day(10), type: .expense),
            Transaction(id: 33, title: "Music Subscription", category: .subscriptions, amount: 10.99, date: day(10), type: .expense),
        ]
    }
#endif
}
#if LAB

/// FinApp Lab's longer list (C6): 28 income and 32 expense rows from April to June 2026,
/// so both dashboard tabs scroll. Each row has its own date within its tab, so the
/// newest-first order never depends on how the sort orders ties.
enum LabSeedData {
    static func make() -> [Transaction] {
        let cal = Calendar(identifier: .gregorian)
        func day(_ month: Int, _ d: Int) -> Date {
            cal.date(from: DateComponents(year: 2026, month: month, day: d)) ?? Date()
        }
        return [
            // Income (ids 1-28)
            Transaction(id: 1, title: "Monthly Salary", category: .salary, amount: 5200.00, date: day(4, 1), type: .income),
            Transaction(id: 2, title: "Website Project", category: .freelance, amount: 1450.00, date: day(4, 4), type: .income),
            Transaction(id: 3, title: "Dividend Payout", category: .investments, amount: 296.80, date: day(4, 8), type: .income),
            Transaction(id: 4, title: "Logo Design Gig", category: .freelance, amount: 375.00, date: day(4, 12), type: .income),
            Transaction(id: 5, title: "Tax Refund", category: .refunds, amount: 540.50, date: day(4, 15), type: .income),
            Transaction(id: 6, title: "Savings Interest", category: .investments, amount: 42.15, date: day(4, 20), type: .income),
            Transaction(id: 7, title: "Birthday Gift", category: .gifts, amount: 200.00, date: day(4, 23), type: .income),
            Transaction(id: 8, title: "App Store Payout", category: .freelance, amount: 128.40, date: day(4, 27), type: .income),
            Transaction(id: 9, title: "Returned Headphones", category: .refunds, amount: 89.99, date: day(4, 29), type: .income),
            Transaction(id: 10, title: "Monthly Salary", category: .salary, amount: 5200.00, date: day(5, 1), type: .income),
            Transaction(id: 11, title: "Consulting Retainer", category: .freelance, amount: 900.00, date: day(5, 3), type: .income),
            Transaction(id: 12, title: "Dividend Payout", category: .investments, amount: 301.25, date: day(5, 6), type: .income),
            Transaction(id: 13, title: "Mobile App Prototype", category: .freelance, amount: 1200.00, date: day(5, 9), type: .income),
            Transaction(id: 14, title: "Insurance Refund", category: .refunds, amount: 132.00, date: day(5, 12), type: .income),
            Transaction(id: 15, title: "Performance Bonus", category: .salary, amount: 1500.00, date: day(5, 15), type: .income),
            Transaction(id: 16, title: "Stock Sale", category: .investments, amount: 860.00, date: day(5, 18), type: .income),
            Transaction(id: 17, title: "Wedding Gift", category: .gifts, amount: 150.00, date: day(5, 21), type: .income),
            Transaction(id: 18, title: "Copywriting Job", category: .freelance, amount: 420.00, date: day(5, 25), type: .income),
            Transaction(id: 19, title: "Savings Interest", category: .investments, amount: 43.02, date: day(5, 28), type: .income),
            Transaction(id: 20, title: "Monthly Salary", category: .salary, amount: 5200.00, date: day(6, 1), type: .income),
            Transaction(id: 21, title: "Photography Gig", category: .freelance, amount: 650.00, date: day(6, 2), type: .income),
            Transaction(id: 22, title: "Cashback Reward", category: .refunds, amount: 24.60, date: day(6, 3), type: .income),
            Transaction(id: 23, title: "Website Project", category: .freelance, amount: 1450.00, date: day(6, 5), type: .income),
            Transaction(id: 24, title: "Dividend Payout", category: .investments, amount: 318.40, date: day(6, 6), type: .income),
            Transaction(id: 25, title: "Birthday Gift", category: .gifts, amount: 200.00, date: day(6, 7), type: .income),
            Transaction(id: 26, title: "Tax Refund", category: .refunds, amount: 540.50, date: day(6, 8), type: .income),
            Transaction(id: 27, title: "Logo Design Gig", category: .freelance, amount: 375.00, date: day(6, 9), type: .income),
            Transaction(id: 28, title: "Tutoring Sessions", category: .freelance, amount: 240.00, date: day(6, 10), type: .income),
            // Expenses (ids 101-132)
            Transaction(id: 101, title: "Apartment Rent", category: .rent, amount: 1800.00, date: day(4, 1), type: .expense),
            Transaction(id: 102, title: "Weekly Groceries", category: .groceries, amount: 126.45, date: day(4, 3), type: .expense),
            Transaction(id: 103, title: "Electricity Bill", category: .utilities, amount: 88.20, date: day(4, 5), type: .expense),
            Transaction(id: 104, title: "Ramen Lunch", category: .dining, amount: 18.75, date: day(4, 7), type: .expense),
            Transaction(id: 105, title: "Gas Station", category: .transport, amount: 52.30, date: day(4, 9), type: .expense),
            Transaction(id: 106, title: "Running Shoes", category: .shopping, amount: 129.00, date: day(4, 11), type: .expense),
            Transaction(id: 107, title: "Concert Tickets", category: .entertainment, amount: 96.00, date: day(4, 14), type: .expense),
            Transaction(id: 108, title: "Dentist Visit", category: .health, amount: 120.00, date: day(4, 17), type: .expense),
            Transaction(id: 109, title: "Cloud Storage", category: .subscriptions, amount: 2.99, date: day(4, 19), type: .expense),
            Transaction(id: 110, title: "Weekly Groceries", category: .groceries, amount: 97.60, date: day(4, 22), type: .expense),
            Transaction(id: 111, title: "Water Bill", category: .utilities, amount: 34.50, date: day(4, 25), type: .expense),
            Transaction(id: 112, title: "Taxi to Airport", category: .transport, amount: 46.80, date: day(4, 28), type: .expense),
            Transaction(id: 113, title: "Apartment Rent", category: .rent, amount: 1800.00, date: day(5, 1), type: .expense),
            Transaction(id: 114, title: "Farmers Market", category: .groceries, amount: 42.30, date: day(5, 4), type: .expense),
            Transaction(id: 115, title: "Pizza Night", category: .dining, amount: 36.40, date: day(5, 7), type: .expense),
            Transaction(id: 116, title: "Train Tickets", category: .transport, amount: 74.00, date: day(5, 10), type: .expense),
            Transaction(id: 117, title: "Desk Lamp", category: .shopping, amount: 45.99, date: day(5, 13), type: .expense),
            Transaction(id: 118, title: "Museum Pass", category: .entertainment, amount: 25.00, date: day(5, 16), type: .expense),
            Transaction(id: 119, title: "Gym Membership", category: .health, amount: 45.00, date: day(5, 19), type: .expense),
            Transaction(id: 120, title: "Phone Plan", category: .utilities, amount: 39.99, date: day(5, 22), type: .expense),
            Transaction(id: 121, title: "Weekly Groceries", category: .groceries, amount: 118.25, date: day(5, 26), type: .expense),
            Transaction(id: 122, title: "News Subscription", category: .subscriptions, amount: 8.99, date: day(5, 29), type: .expense),
            Transaction(id: 123, title: "Apartment Rent", category: .rent, amount: 1800.00, date: day(6, 1), type: .expense),
            Transaction(id: 124, title: "Weekly Groceries", category: .groceries, amount: 142.30, date: day(6, 2), type: .expense),
            Transaction(id: 125, title: "Electricity Bill", category: .utilities, amount: 96.75, date: day(6, 3), type: .expense),
            Transaction(id: 126, title: "Metro Card Top-up", category: .transport, amount: 40.00, date: day(6, 4), type: .expense),
            Transaction(id: 127, title: "New Sneakers", category: .shopping, amount: 119.99, date: day(6, 5), type: .expense),
            Transaction(id: 128, title: "Movie Night", category: .entertainment, amount: 28.50, date: day(6, 6), type: .expense),
            Transaction(id: 129, title: "Pharmacy", category: .health, amount: 33.10, date: day(6, 7), type: .expense),
            Transaction(id: 130, title: "Coffee Runs", category: .dining, amount: 22.80, date: day(6, 8), type: .expense),
            Transaction(id: 131, title: "Streaming Plan", category: .subscriptions, amount: 15.99, date: day(6, 9), type: .expense),
            Transaction(id: 132, title: "Internet Bill", category: .utilities, amount: 59.99, date: day(6, 10), type: .expense),
        ]
    }

    /// One past the highest seed id, so a transaction added in the Lab never reuses one.
    static let nextId = (make().map(\.id).max() ?? 0) + 1
}
#endif

/// In-memory transaction store (mirrors the Android TransactionRepository).
final class TransactionStore: ObservableObject {
    @Published private(set) var transactions: [Transaction] = SeedData.make()
#if LAB
    private var nextId: Int = LabSeedData.nextId
#else
    private var nextId: Int = 34
#endif

    func add(title: String, amount: Double, category: Category, date: Date, type: TransactionType, notes: String = "") {
        transactions.append(
            Transaction(id: nextId, title: title, category: category, amount: amount, date: date, type: type, notes: notes)
        )
        nextId += 1
        AppLog.event("Transaction added: \(type.rawValue) \"\(title)\" \(amount)")
    }

    var income: [Transaction] { transactions.filter { $0.type == .income }.sorted { $0.date > $1.date } }
    var expenses: [Transaction] { transactions.filter { $0.type == .expense }.sorted { $0.date > $1.date } }
    var totalIncome: Double { income.reduce(0) { $0 + $1.amount } }
    var totalExpenses: Double { expenses.reduce(0) { $0 + $1.amount } }
    var balance: Double { totalIncome - totalExpenses }
}

/// In-memory app settings (mirrors the Android SettingsRepository).
final class SettingsStore: ObservableObject {
    @Published var currency: Currency = .usd
    @Published var theme: ThemeMode = .light
}
