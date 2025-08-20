//
//  ScrumDetailView.swift
//  LearningProject1
//
//  Created by Ladislav Davídek on 12.08.2025.
//

import SwiftUI

struct ScrumDetailView: View {
    let scrum: DailyScrum
    
    var body: some View {
        List {
            Section(header: Text("Meeting Info")) {
                HStack {
    //                Spacer()
                    VStack {
                        Text("35 min")
                            .font(.title3)
                            .fontWeight(.light)
                            .padding(8)
                        Text("LENGTH")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                    Divider()
                    Spacer()
                    VStack {
                        Text("\(scrum.theme.name)")
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .foregroundColor(scrum.theme.accentColor)
                            .background(scrum.theme.mainColor)
                            .cornerRadius(24)
                            .font(.title3)
                            .fontWeight(.light)
                            .padding(8)
                            .font(.headline)
                        Text("THEME")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                    Divider()
                    Spacer()
                    VStack {
                        Text("\(scrum.attendees.count)")
                            .padding(8)
                            .font(.title3)
                            .fontWeight(.light)
                            .font(.headline)
                        Text("ATTENDEES")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
                .accessibilityElement(children: .combine)
            }
            Section(header: Text("topics to discuss")) {
                if scrum.attendees.count > 0 {
                    ForEach(scrum.attendees) { attendee in
                        let attendeeName = PersonTools.getFullName(attendee)
                        Label(attendeeName, systemImage: "person")
                    }
                } else {
                    Text("None")
                        .foregroundStyle(.secondary)
                }
            }
            Section(header: Text("Participants")) {
                if scrum.attendees.count > 0 {
                    ForEach(scrum.attendees) { attendee in
                        let attendeeName = PersonTools.getFullName(attendee)
                        Label(attendeeName, systemImage: "person")
                    }
                } else {
                    Text("None")
                        .foregroundStyle(.secondary)
                }
            }
        }
        .navigationTitle(scrum.title)
        .toolbar(content: {
            ToolbarItem(placement: .topBarTrailing) {
                Button(action: editScrum) {
                    Label("Edit Scrum", systemImage: "square.and.pencil")
                }
            }
        })
    }
    
    private func editScrum() {
        
    }
}

#Preview {
    ScrumDetailView(scrum: DailyScrum.sampleData[2])
}
