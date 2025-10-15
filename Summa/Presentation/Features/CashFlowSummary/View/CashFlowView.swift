//
//  HomeView.swift
//  Summa
//
//  Created by Christopher Julius on 04/10/25.
//

import SwiftUI

struct CashFlowView: View {
    @State private var selectedRange: DayRange = .day
    @State private var customStartDate = Date().addingTimeInterval(-86400)
    @State private var customEndDate = Date()
    
    @StateObject private var viewModel = CashFlowViewModel()
    var body: some View {
        VStack{
            Text("Cash Flow Summary")
            Text("\(CurrencyFormatter.string(from: viewModel.profitLoss))")
                .font(.largeTitle)
                .foregroundColor(.green)
                .bold()
            Spacer()
            NetWorthChartView(viewModel: viewModel)
                .frame(height: 200)
                .padding(.horizontal, 20)
                .padding(.top, 20)
            // button to customize the chart range
            DayRangeButton(selectedRange: $selectedRange, customStartDate: $customStartDate, customEndDate: $customEndDate) {
                start, end in
                print("Selected range: \(start) to \(end)")
                viewModel.loadData(startDate: start, endDate: end)
            }
                .padding(.top, 10)
            SummaryCardView(title: "Income", amount: viewModel.income)
                .padding(.horizontal, 20)
                .padding(.top,16)
            SummaryCardView(title: "Expense", amount: viewModel.expense)
                .padding(.horizontal, 20)
                .padding(.top,16)
            Spacer()
        }.onAppear{
            let (start, end) = selectedRange.calculateDates()
            viewModel.loadData(startDate: start, endDate: end)
        }
    }
}

#Preview {
    CashFlowView()
}


// Requirement [Expenses Page]
// 1. Track Expenses over time (chart) maybe barchart [the chart should also be categorized to see which category that I spend the most] so maybe a pie chart is also a good idea.
// 2. Show Goals or limit and how far my expenses from that limit. limit can be set daily or monthly [monthly then calculate the daily expenses by code]
// 3. Categorize the expenses and how to properly categorize it? maybe by tags?
// 4. Show the list of expenses below the chart with pagination or infinite scroll [detail like transaction idea, connected to my other page that will handle cash flow].
// 5. Ability to add new expense from this page
// 6. Ability to edit or delete expense from this page
// 7. Filter the expenses by date range, category, or tags
// 8. Search the expenses by name or notes

