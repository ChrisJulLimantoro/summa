//
//  HomeView.swift
//  Summa
//
//  Created by Christopher Julius on 04/10/25.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        VStack{
            Spacer()
            Text("Total Net Worth")
            Text("$12,345.67")
                .font(.largeTitle)
                .bold()
            Spacer()
        }
    }
}

#Preview {
    HomeView()
}
