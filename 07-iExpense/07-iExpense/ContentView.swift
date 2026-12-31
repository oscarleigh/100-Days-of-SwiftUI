import SwiftUI

struct ExpenseItem : Identifiable, Codable {
    var id = UUID()
    let name: String
    let type: String
    let amount: Double
}

@Observable
class Expenses {
    var items = [ExpenseItem]() {
        didSet {
            if let encoded = try? JSONEncoder().encode(items) {
                UserDefaults.standard.set(encoded, forKey: "Items")
            }
        }
    }
    
    init() {
        if let savedItems = UserDefaults.standard.data(forKey: "Items") {
            if let decodedItems = try? JSONDecoder().decode([ExpenseItem].self, from: savedItems) {
                items = decodedItems
                return
            }
        }
        
        items = []
    }
}

struct smallExpense : ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.headline)
    }
}

extension View {
    func smallExpenseStyle() -> some View {
        modifier(smallExpense())
    }
}

struct mediumExpense : ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.title)
    }
}

extension View {
    func mediumExpenseStyle() -> some View {
        modifier(mediumExpense())
    }
}

struct largeExpense : ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.largeTitle)
    }
}

extension View {
    func largeExpenseStyle() -> some View {
        modifier(largeExpense())
    }
}

struct ContentView: View {
    @State private var expenses = Expenses()
    
    @State private var showingAddView = false
    
    var personalItems: [ExpenseItem] {
        expenses.items.filter {$0.type == "Personal"}
    }
    
    var businessItems: [ExpenseItem] {
        expenses.items.filter {$0.type == "Business"}
    }

    
    var body: some View {
        NavigationStack {
            List {
                Section(personalItems.count > 0 ? "Personal" : "") {
                    ForEach(personalItems) { item in
                        HStack {
                            VStack(alignment: .leading) {
                                Text(item.name)
                                    .font(.headline)
                                
                                Text(item.type)
                            }
                            
                            Spacer()
                            
                            if item.amount < 10 {
                                Text(item.amount, format: .currency(code: Locale.current.currency?.identifier ?? "GBP"))
                                    .smallExpenseStyle()
                            } else if item.amount < 100 {
                                Text(item.amount, format: .currency(code: Locale.current.currency?.identifier ?? "GBP"))
                                    .mediumExpenseStyle()
                            } else {
                                Text(item.amount, format: .currency(code: Locale.current.currency?.identifier ?? "GBP"))
                                    .largeExpenseStyle()
                            }
                        }
                    }
                    .onDelete {offsets in removeItems(at: offsets, from: personalItems)}
                }
                
                Section(businessItems.count > 0 ? "Business" : "") {
                    ForEach(businessItems) { item in
                        HStack {
                            VStack(alignment: .leading) {
                                Text(item.name)
                                    .font(.headline)
                                
                                Text(item.type)
                            }
                            
                            Spacer()
                            
                            if item.amount < 10 {
                                Text(item.amount, format: .currency(code: Locale.current.currency?.identifier ?? "GBP"))
                                    .smallExpenseStyle()
                            } else if item.amount < 100 {
                                Text(item.amount, format: .currency(code: Locale.current.currency?.identifier ?? "GBP"))
                                    .mediumExpenseStyle()
                            } else {
                                Text(item.amount, format: .currency(code: Locale.current.currency?.identifier ?? "GBP"))
                                    .largeExpenseStyle()
                            }
                        }
                    }
                    .onDelete {offsets in removeItems(at: offsets, from: businessItems)}
                }
            }
            .navigationTitle("iExpense")
            .toolbar {
                Button("Add expense", systemImage: "plus") {
                    showingAddView = true
                }
            }
            
            .sheet(isPresented: $showingAddView) {
                AddView(expenses: expenses)
            }
        }
    }
    
    func removeItems(at offsets: IndexSet, from source: [ExpenseItem]) {
        let ids = offsets.map { source[$0].id }
        expenses.items.removeAll{ ids.contains($0.id) }
    }
}

#Preview {
    ContentView()
}

