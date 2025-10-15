//
//  ExpsensesListView.swift
//  Summa
//
//  Created by Christopher Julius on 12/10/25.
//

import SwiftUI

struct ExpensesListView: View {
    var body: some View {
        VStack{
            List{
                ForEach(0..<20) { item in
                    HStack{
                        Text("Category \(item + 1)")
                        Spacer()
                        Text("$\(Double(item + 1) * 100, specifier: "%.2f")")
                    }
                }
                Text("Total Expenses: $1234.56")
                Text("Average Daily Expense: $45.67")
            }.listStyle(.plain)
        }
    }
}

#Preview {
    ExpensesListView()
}
