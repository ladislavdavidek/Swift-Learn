//
//  ScrumDetailEditView.swift
//  LearningProject1
//
//  Created by Ladislav Davídek on 12.08.2025.
//

import SwiftUI

struct ScrumDetailEditView: View {
    @State var scrum: DailyScrum
    @State private var attendeeName = ""
    @State private var newTopic = ""
    @State private var showsPersonsList = false
    
    var body: some View {
        Form {
            Section(header: Text("Meeting details")) {
                TextField("Title", text: $scrum.title)
                HStack {
                    Slider(value: $scrum.lengthMinutes, in: 5...30, step: 1) {
                        Text("Length")
                    }
                    Spacer()
                    Text("\(Int(scrum.lengthMinutes)) minutes")
                }
            }
            Section(header: Text("Topics")) {
                if scrum.topics.count > 0 {
                    ForEach(scrum.topics, id: \.self) { topic in
                        Text(topic)
                    }
                    .onDelete { indices in
                        scrum.topics.remove(atOffsets: indices)
                    }
                } else {
                    Text("None")
                        .foregroundStyle(.secondary)
                }
                HStack {
                    TextField("New topic...", text: $scrum.title)
                    Spacer()
                    Button("Add", action:addTopic)
                }
            }
            Section(header: Text("Attendees")) {
                if scrum.attendees.count > 0 {
                    ForEach(scrum.attendees) { attendee in
                        let name = PersonTools.getFullName(attendee)
                        Text(name)
                    }
                    .onDelete { indices in
                        scrum.attendees.remove(atOffsets: indices)
                    }
                } else {
                    Text("None")
                        .foregroundStyle(.secondary)
                }
                Button("Select Attendees...") {
                    addTopic()
                }
            }
        }
        .sheet(isPresented: $showsPersonsList) {
            NavigationStack {
                PersonsList()
            }
        }
    }
    
    private func addAttendee() {
        print("TODO: Open Attendees list and select attendees...")
    }
    
    private func addTopic() {
        showsPersonsList.toggle()
        print("TODO: Add topic to scrum...")
    }
}

#Preview {
    let scrum = DailyScrum.emptyScrum
    ScrumDetailEditView(scrum: scrum)
}
