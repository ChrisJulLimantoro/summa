//
//  MainView.swift
//  Summa
//
//  Created by Christopher Julius on 07/10/25.
//

import SwiftUI

struct MainView: View {
    @State private var selectedTab = 0
    var body: some View {
        TabView(selection: $selectedTab) {
            CashFlowView()
                .tabItem {
                    Label("Cash Flow", systemImage: "chart.bar.fill")
                }
                .tag(0)

            Text("Another Page")
                .tabItem {
                    Label("Something", systemImage: "list.bullet")
                }
                .tag(1)

            Text("Profile")
                .tabItem {
                    Label("Profile", systemImage: "person.fill")
                }
                .tag(2)
        }
    }
}

#Preview {
    MainView()
}



// Requirement
// 1. 
