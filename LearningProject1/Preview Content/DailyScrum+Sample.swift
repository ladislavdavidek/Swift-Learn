//
//  DailyScrum+Sample.swift
//  LearningProject1
//
//  Created by Ladislav Davídek on 12.08.2025.
//

import Foundation
import ThemeKit

extension DailyScrum {
    
    static var emptyScrum: DailyScrum {
        DailyScrum(
            title: "",
            attendees: [],
            topics: [],
            lengthMinutes: 0,
            theme: .sky,
            date: Date(),
        )
    }
    
    static let sampleData: [DailyScrum] = [
        DailyScrum(
            title: "Design",
            attendees: [
//                "ladislav.davidek",
//                "vilem.krejci",
//                "jakub.stepanek",
            ],
            topics: [
                
            ],
            lengthMinutes: 60,
            theme: .lavender,
            date: Date(timeIntervalSince1970: TimeInterval(468465120)),
        ),
        DailyScrum(
            title: "Development",
            attendees: [
//                "ladislav.davidek",
//                "dominik.zecolli",
//                "jakub.stepanek",
            ],
            topics: [
                
            ],
            lengthMinutes: 90,
            theme: .poppy,
            date: Date(timeIntervalSince1970: TimeInterval(468465120)),
        ),
        DailyScrum(
            title: "Plan Strategy",
            attendees: [
//                "vilem.krejci",
//                "jakub.stepanek",
//                "dominik.zecolli",
            ],
            topics: [
                "Financing",
            ],
            lengthMinutes: 35,
            theme: .yellow,
            date: Date(timeIntervalSince1970: TimeInterval(468465120)),
        ),
        DailyScrum(
            title: "Marketing",
            attendees: [
//                "vilem.krejci",
//                "jakub.stepanek",
            ],
            topics: [
                "Marketing strategy",
                "New product launch",
                "Who to pay for campaign?",
            ],
            lengthMinutes: 15,
            theme: .navy,
            date: Date(timeIntervalSince1970: TimeInterval(468465120)),
        ),
        DailyScrum(
            title: "Bug Fixing",
            attendees: [
//                "ladislav.davidek",
//                "vilem.krejci",
//                "dominik.zecolli",
            ],
            topics: [
                
            ],
            lengthMinutes: 20,
            theme: .orange,
            date: Date(timeIntervalSince1970: TimeInterval(468465120)),
        ),
        DailyScrum(
            title: "UI/UX Review",
            attendees: [
//                "ladislav.davidek",
//                "vilem.krejci",
            ],
            topics: [
                "Check unsatisfying screens",
            ],
            lengthMinutes: 45,
            theme: .bubblegum,
            date: Date(timeIntervalSince1970: TimeInterval(468465120)),
        ),
    ]
}
