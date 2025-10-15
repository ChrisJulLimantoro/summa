//
//  SummaApp.swift
//  Summa
//
//  Created by Christopher Julius on 04/10/25.
//

import SwiftUI
import SwiftData

@main
struct SummaApp: App {
    var body: some Scene {
        WindowGroup {
            MainView() // or your root view
        }
        .modelContainer(DataController.shared.container)
    }
}
