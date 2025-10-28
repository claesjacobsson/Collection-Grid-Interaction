import SwiftUI

struct ExpenseSection: View {
    var openDetails: Bool
    var animate: Namespace.ID
    var expense: Expense
    var closeAction: () -> Void

    init(openDetails: Bool, animate: Namespace.ID, expense: Expense, closeAction: @escaping () -> Void) {
        self.closeAction = closeAction
        self.openDetails = openDetails
        self.animate = animate
        self.expense = expense
    }

    var body: some View {
        VStack(alignment: .leading) {
            if !openDetails {
                HStack {
                    LazyVGrid(columns: [GridItem(.fixed(30), spacing: 5), GridItem(.fixed(30), spacing: 4)], alignment: .leading, spacing: 4) {
                        ForEach(expense.expenses, id: \ .self) { item in
                            Circle()
                                .foregroundStyle(.quaternary)
                                .frame(width: 32)
                                .overlay {
                                    Image(systemName: item.image)
                                        .foregroundStyle(.white)
                                }
                                .matchedGeometryEffect(id: "item-\(item.title)", in: animate)
                        }
                    }
                    .frame(maxWidth: 70)

                    VStack(alignment: .leading) {
                        Text(expense.title)
                            .font(.title2.weight(.semibold))
                            .matchedGeometryEffect(id: "title-\(expense.title)", in: animate)
                        Text("\(expense.expenses.count) Items")
                            .font(.callout.weight(.semibold))
                            .foregroundStyle(.gray)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)

                    Image(systemName: "chevron.right")
                        .foregroundStyle(.tertiary)
                        .fontWeight(.bold)
                }
                .contentShape(Rectangle())
                .onTapGesture {
                    closeAction()
                }
            } else {
                HStack {
                    Text(expense.title)
                        .font(.title2.weight(.semibold))
                        .foregroundStyle(.secondary)
                        .matchedGeometryEffect(id: "title-\(expense.title)", in: animate)
                    Spacer()
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(.quaternary)
                        .font(.title)
                        .onTapGesture { closeAction() }
                }

                ForEach(expense.expenses, id: \ .self) { item in
                    HStack {
                        Circle()
                            .frame(width: 55)
                            .overlay(
                                Image(systemName: item.image)
                                    .foregroundStyle(.white)
                                    .scaleEffect(1.5)
                            )
                            .matchedGeometryEffect(id: "item-\(item.title)", in: animate)

                        VStack(alignment: .leading) {
                            Text(item.title)
                                .font(.title3.weight(.semibold))
                            Text(item.amount.formatted(.currency(code: "USD")))
                                .font(.callout.weight(.semibold))
                                .foregroundStyle(.secondary)
                        }
                        Spacer()
                        Image(systemName: "chevron.right")
                            .foregroundStyle(.tertiary)
                            .bold()
                    }
                }
            }
        }
        .padding()
        .overlay(RoundedRectangle(cornerRadius: 20).stroke(.gray))
        .padding(.horizontal)
    }
}

#Preview {
    @Namespace var ns
    return ExpenseSection(openDetails: false, animate: ns, expense: Expense(title: "Sample", expenses: [ExpenseItem(title: "Item", amount: 1.0, image: "star")])) {}
}
