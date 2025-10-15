//
//  DataController.swift
//  Summa
//
//  Created by Christopher Julius on 05/10/25.
//

import SwiftData
import Foundation

@MainActor
final class DataController {
    static let shared = DataController()
    
    let container: ModelContainer
    var context: ModelContext { container.mainContext }
    
    private init() {
        do {
            // Register all your models here
            let schema = Schema([
                Account.self,
                Transaction.self
            ])
            let config = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
            container = try ModelContainer(for: schema, configurations: [config])
        } catch {
            fatalError("Failed to initialize SwiftData container: \(error)")
        }
    }
}
