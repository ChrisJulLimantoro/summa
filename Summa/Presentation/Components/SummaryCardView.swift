//
//  CategoryCardView.swift
//  Summa
//
//  Created by Christopher Julius on 04/10/25.
//

import SwiftUI

struct SummaryCardView: View {
    var title: String = "Income"
    var amount: Double = 5000
    var body: some View {
        HStack(alignment: .center){
            VStack(alignment: .leading){
                Text("\(title)")
                    .foregroundColor(.gray)
                Text("\(CurrencyFormatter.string(from: amount))")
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
