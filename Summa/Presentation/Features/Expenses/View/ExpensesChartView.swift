//
//  ExpensesChartView.swift
//  Summa
//
//  Created by Christopher Julius on 12/10/25.
//

import SwiftUI

struct ExpensesChartView: View {
    @State var selectedTab: Int = 0
    var body: some View {
        // TabView with Chart Selection [Manual Tab View] since i want to custom the tab
        VStack {
            HStack{
                Button(action: {
                    // Action to show Bar Chart
                    selectedTab = 0
                }) {
                    Text("Bar Chart".localized)
                        .padding()
                        .background(Color.blue.opacity(0.2))
                        .cornerRadius(8)
                }
                Button(action: {
                    // Action to show Bar Chart
                    selectedTab = 1
                }) {
                    Text("Pie Chart".localized)
                        .padding()
                        .background(Color.blue.opacity(0.2))
                        .cornerRadius(8)
                }
            }
            TabView(selection: $selectedTab) {
                Text("Bar Chart Placeholder")
                    .tag(0)
                Text("Pie Chart Placeholder")
                    .tag(1)
            }
                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
                .padding(.horizontal, 16)
            Spacer()
        }
        
        // Time Selection
    }
}

#Preview {
    ExpensesChartView()
}
