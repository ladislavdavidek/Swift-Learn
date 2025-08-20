//
//  SettingsListView.swift
//  LearningProject1
//
//  Created by Ladislav Davídek on 13.08.2025.
//

import SwiftUI

struct SettingsListView: View {
    var body: some View {
        List {
            Section(header: Text("User")) {
                Label("User name", systemImage: "person")
                HStack {
                    Label("Role", systemImage: "person")
                    Spacer()
                    Text("role")
                        .foregroundStyle(.secondary)
                }
            }
            Section(header: Text("Scrum options")) {
                Label("Scrum types", systemImage: "questionmark.square")
                Label("Conference Rooms", systemImage: "questionmark.square")
                Label("Meeting types", systemImage: "questionmark.square")
            }
            
            Section(header: Text("Personel")) {
                Label("People", systemImage: "person.2")
                Label("Roles", systemImage: "questionmark.square")
                Label("Meeting types", systemImage: "questionmark.square")
            }
            
            Section(header: Text("Dev tools")) {
                Label("Signed user", systemImage: "person.2")
                Label("Change role", systemImage: "questionmark.square")
            }
        }
        .navigationTitle("Management")
    }
}

#Preview {
    SettingsListView()
}
