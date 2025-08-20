//
//  LearningProject1App.swift
//  LearningProject1
//
//  Created by Ladislav Davídek on 12.08.2025.
//

import SwiftUI
import SwiftData

@main
struct LearningProject1App: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            DailyScrum.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            MainTabsView()
        }
        .modelContainer(sharedModelContainer)
    }
}
