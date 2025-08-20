//
//  Person.swift
//  LearningProject1
//
//  Created by Ladislav Davídek on 12.08.2025.
//

import Foundation
import SwiftData

@Model
final class Person: Identifiable {
    var id: UUID
    var firstName: String
    var lastName: String
    var workIdentifier: String

    init(firstName: String, lastName: String) {
        self.id = UUID()
        self.firstName = firstName
        self.lastName = lastName
        self.workIdentifier = PersonTools.createWorkIdentifier(firstName: firstName, lastName: lastName)
    }
}
