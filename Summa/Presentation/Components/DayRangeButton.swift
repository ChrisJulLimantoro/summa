//
//  DayRangeButton.swift
//  Summa
//
//  Created by Christopher Julius on 04/10/25.
//

import SwiftUI

struct DayRangeButton: View {
    @Binding var selectedRange: DayRange
    @Binding var customStartDate: Date
    @Binding var customEndDate: Date
    
    @State private var showCustomPicker = false
    
    var onRangeChanged: ((Date, Date) -> Void)? = nil
    
    var body: some View {
        HStack {
            ForEach(DayRange.allCases, id: \.self) { range in
                Button(action: {
                    selectedRange = range
                    
                    if range == .custom {
                        showCustomPicker.toggle()
                    } else {
                        let (start, end) = range.calculateDates()
                        onRangeChanged?(start, end)
                    }
                }) {
                    if range != .custom {
                        Text(range.rawValue)
                            .font(.caption)
                            .fontWeight(selectedRange == range ? .bold : .regular)
                            .foregroundColor(selectedRange == range ? .white : .gray)
                            .padding(.vertical, 6)
                            .padding(.horizontal, 12)
                            .background(
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(selectedRange == range ? Color.gray : Color.clear)
                            )
                    } else {
                        Image(systemName: "calendar")
                            .font(.caption)
                            .foregroundColor(selectedRange == range ? .white : .gray)
                            .padding(.vertical, 6)
                            .padding(.horizontal, 12)
                            .background(
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(selectedRange == range ? Color.gray : Color.clear)
                            )
                    }
                }
            }
        }
        .padding(10)
        .background(
            RoundedRectangle(cornerRadius: 10)
                .fill(.gray.opacity(0.2))
        )
        .sheet(isPresented: $showCustomPicker) {
            CustomDateRangePicker(
                startDate: $customStartDate,
                endDate: $customEndDate,
                onApply: {
                    selectedRange = .custom
                    onRangeChanged?(customStartDate, customEndDate)
                    showCustomPicker = false
                }
            )
            .presentationDetents([.medium])
        }
    }
}

enum DayRange: String, CaseIterable {
    case day = "1D"
    case week = "1W"
    case month = "1M"
    case ytd = "YTD"
    case all = "ALL"
    case custom = "CUSTOM"
    
    func calculateDates() -> (Date, Date) {
        let calendar = Calendar.current
        let now = Date()
        
        switch self {
        case .day:
            let start = calendar.date(byAdding: .day, value: -1, to: now)!
            return (start, now)
        case .week:
            let start = calendar.date(byAdding: .weekOfYear, value: -1, to: now)!
            return (start, now)
        case .month:
            let start = calendar.date(byAdding: .month, value: -1, to: now)!
            return (start, now)
        case .ytd:
            let start = calendar.date(from: calendar.dateComponents([.year], from: now))!
            return (start, now)
        case .all:
            // date with timestamp 0
            let start = Date(timeIntervalSince1970: 0)
            return (start, now)
        case .custom:
            return (now, now)
        }
    }
}

/// Custom Date Range Picker Sheet
struct CustomDateRangePicker: View {
    @Binding var startDate: Date
    @Binding var endDate: Date
    var onApply: () -> Void
    
    var body: some View {
        NavigationView {
            Form {
                DatePicker("Start Date", selection: $startDate, in: ...Date(), displayedComponents: .date)
                DatePicker("End Date", selection: $endDate, in: startDate...Date(), displayedComponents: .date)
            }
            .navigationTitle("Select Range")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Apply") {
                        onApply()
                    }
                }
            }
        }
    }
}

#Preview {
    DayRangeButton(
        selectedRange: .constant(.day),
        customStartDate: .constant(Date().addingTimeInterval(-86400)),
        customEndDate: .constant(Date()),
        onRangeChanged: { start, end in
            print("Date range updated:", start, "to", end)
        }
    )
    .padding()
}
