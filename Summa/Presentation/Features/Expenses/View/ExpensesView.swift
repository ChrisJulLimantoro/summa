//
//  ExpensesView.swift
//  Summa
//
//  Created by Christopher Julius on 12/10/25.
//

import SwiftUI

struct ExpensesView: View {
    var body: some View {
        // Title
        Text("Expenses")
            .font(.largeTitle)
            .bold()
            .padding(.top, 20)
        // Chart With tab selection [Bar Chart or PieChart]
        ExpensesChartView()
            .frame(height: 400)
        // List of Expenses with Date Header and activation to edit delete and so
        ExpensesListView()
        Spacer()
    }
}

#Preview {
    ExpensesView()
}
