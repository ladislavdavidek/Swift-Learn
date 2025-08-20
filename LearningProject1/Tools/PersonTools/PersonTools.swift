//
//  PersonTools.swift
//  LearningProject1
//
//  Created by Ladislav Davídek on 12.08.2025.
//

import Foundation

struct PersonTools {
    static func createWorkIdentifier(firstName: String, lastName: String) -> String {
        "\(firstName.lowercased()).\(lastName.lowercased())"
    }
    static func getFullName(_ person: Person) -> String {
        "\(person.firstName) \(person.lastName)"
    }
}
