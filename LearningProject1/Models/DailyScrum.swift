//
//  DailyScrum.swift
//  LearningProject1
//
//  Created by Ladislav Davídek on 12.08.2025.
//

import Foundation
import ThemeKit
import SwiftData

@Model
final class DailyScrum: Identifiable {
    var id: UUID
    var title: String
    var attendees: [Person]
    var topics: [String]
    var lengthMinutes: Double
    var theme: Theme
    var date: Date
    
    init(title: String, attendees: [Person], topics: [String], lengthMinutes: Double, theme: Theme, date: Date) {
        self.id = UUID()
        self.title = title
        self.attendees = attendees
        self.topics = topics
        self.lengthMinutes = lengthMinutes
        self.theme = theme
        self.date = date
    }
}
