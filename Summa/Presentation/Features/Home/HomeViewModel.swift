//
//  HomeViewModel.swift
//  Summa
//
//  Created by Christopher Julius on 05/10/25.
//

import Foundation
import SwiftData
import Charts

// MARK: - ChartPoint (Equatable fix)
struct ChartPoint: Identifiable, Equatable {
    let date: Date
    let income: Double
    let expense: Double
    
    // Use date as id (unique per aggregated entry)
    var id: Date { date }
}


@MainActor
public final class HomeViewModel: ObservableObject {
        @Published var data: [ChartPoint] = []
        
        func loadData(startDate: Date, endDate: Date) {
            let context = DataController.shared.context
            let descriptor = FetchDescriptor<Transaction>(
                predicate: #Predicate { $0.date >= startDate && $0.date <= endDate },
                sortBy: [SortDescriptor(\.date)]
            )
            
            do {
                let transactions = try context.fetch(descriptor)
                let grouped = aggregateTransactions(transactions, from: startDate, to: endDate)
                self.data = grouped
            } catch {
                print("Failed to fetch transactions: \(error)")
                self.data = []
            }
        }
        
        private func aggregateTransactions(_ transactions: [Transaction], from start: Date, to end: Date) -> [ChartPoint] {
            guard !transactions.isEmpty else { return [] }
            
            let calendar = Calendar.current
            let days = calendar.dateComponents([.day], from: start, to: end).day ?? 0
            
            // Determine grouping unit
            let grouping: Calendar.Component
            if days <= 7 {
                grouping = .day
            } else if days <= 180 {
                grouping = .weekOfYear
            } else {
                grouping = .month
            }
            
            var groupedDict: [Date: (income: Double, expense: Double)] = [:]
            
            for tx in transactions {
                let groupKey: Date
                switch grouping {
                case .day:
                    groupKey = calendar.startOfDay(for: tx.date)
                case .weekOfYear:
                    groupKey = calendar.date(from: calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: tx.date)) ?? tx.date
                case .month:
                    groupKey = calendar.date(from: calendar.dateComponents([.year, .month], from: tx.date)) ?? tx.date
                default:
                    groupKey = calendar.startOfDay(for: tx.date)
                }
                
                if groupedDict[groupKey] == nil {
                    groupedDict[groupKey] = (0, 0)
                }
                
                if tx.amount >= 0 {
                    groupedDict[groupKey]!.income += tx.amount
                } else {
                    groupedDict[groupKey]!.expense += abs(tx.amount)
                }
            }
            
            // Fill missing dates (for continuous chart)
            let allDates = generateContinuousDates(from: start, to: end, by: grouping)
            var result: [ChartPoint] = []
            for date in allDates {
                let values = groupedDict[date] ?? (0, 0)
                result.append(ChartPoint(date: date, income: values.income, expense: values.expense))
            }
            
            // Sort by date
            return result.sorted { $0.date < $1.date }
        }
        
        private func generateContinuousDates(from start: Date, to end: Date, by component: Calendar.Component) -> [Date] {
            var dates: [Date] = []
            var current = start
            let calendar = Calendar.current
            
            while current <= end {
                dates.append(current)
                if let next = calendar.date(byAdding: component, value: 1, to: current) {
                    current = next
                } else { break }
            }
            return dates
        }
    }
