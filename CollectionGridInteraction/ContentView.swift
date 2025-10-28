import SwiftUI

let data = [ Expense(title: "Daily Needs", expenses: [ExpenseItem(title: "Groceries", amount: 32.50, image: "carrot.fill"), ExpenseItem(title: "Snacks & Beverages", amount: 51.20, image: "waterbottle.fill"),  ExpenseItem(title: "Health & Wellness", amount: 11.50, image: "pills.fill"), ExpenseItem(title: "Essentials", amount: 61.50, image: "house.fill")]),
             Expense(title: "Utilities", expenses: [ExpenseItem(title: "Electricity", amount: 250.89, image: "powerplug.fill"), ExpenseItem(title: "Water", amount: 60.23, image: "waterbottle.fill"), ExpenseItem(title: "Internet", amount: 100.00, image: "wifi") ]),
             Expense(title: "Subscriptions", expenses: [ExpenseItem(title: "Streaming", amount: 35.22, image: "play.fill"), ExpenseItem(title: "Gym", amount: 40.00, image: "dumbbell.fill"), ExpenseItem(title: "Games", amount: 80.00, image: "gamecontroller.fill"), ExpenseItem(title: "Software & Apps", amount: 140.00, image: "computermouse.fill")])
]

struct ContentView: View {
    
    @Namespace var animate
    @State private var selectedExpense: Int? = nil
    @State  var showDetails: Bool = false
    var body: some View {
        VStack {
            ForEach(data.indices , id: \.self){  index in
                ExpenseSection( openDetails: selectedExpense == index, animate: animate ,expense: data[index]) {
                    withAnimation(.bouncy(duration: 0.6)){
                        if selectedExpense == index {
                            selectedExpense = nil
                        } else {
                            selectedExpense = index
                        }
                    }
                }
            }
        }
        
    }
}

#Preview {
    ContentView()
}
