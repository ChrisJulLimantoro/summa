//
//  CategoryCardView.swift
//  Summa
//
//  Created by Christopher Julius on 04/10/25.
//

import SwiftUI

struct SummaryCardView: View {
    var body: some View {
        HStack(alignment: .center){
            VStack(alignment: .leading){
                Text("Income")
                    .foregroundColor(.gray)
                Text("$5,000")
                    .font(.title)
                    .bold()
            }
            Spacer()
            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
                .font(.callout)
        }
        .padding(.vertical, 16)
        .padding(.horizontal, 20)
        .background{
            RoundedRectangle(cornerRadius: 10)
                .fill(Color(.systemGray6))
        }
    }
}

#Preview {
    SummaryCardView()
}
