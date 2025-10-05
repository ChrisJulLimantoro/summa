//
//  HomeView.swift
//  Summa
//
//  Created by Christopher Julius on 04/10/25.
//

import SwiftUI

struct HomeView: View {
    @State private var selectedRange: DayRange = .day
    @State private var customStartDate = Date().addingTimeInterval(-86400)
    @State private var customEndDate = Date()
    
    @StateObject private var viewModel = HomeViewModel()
    var body: some View {
        VStack{
            Text("Record Summary")
            Text("+ $12,345.67")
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
            SummaryCardView()
                .padding(.horizontal, 20)
                .padding(.top,16)
            SummaryCardView()
                .padding(.horizontal, 20)
                .padding(.top,16)
            Spacer()
        }
    }
}

#Preview {
    HomeView()
}
