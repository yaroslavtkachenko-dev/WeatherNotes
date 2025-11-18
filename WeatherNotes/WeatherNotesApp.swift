//
//  WeatherNotesApp.swift
//  WeatherNotes
//
//  Created by Yaroslav Tkachenko on 18.11.2025.
//

import SwiftUI
import CoreData

@main
struct WeatherNotesApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
