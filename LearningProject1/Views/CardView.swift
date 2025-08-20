//
//  CardView.swift
//  LearningProject1
//
//  Created by Ladislav Davídek on 12.08.2025.
//

import SwiftUI

struct CardView: View {
    let scrum: DailyScrum
    var body: some View {
        HStack() {
            RoundedRectangle(cornerRadius: 12)
                .fill(.orange)
                .frame(maxWidth: 8, maxHeight: 48)
            VStack(alignment: .leading) {
                Text(scrum.title)
                    .font(.headline)
                    .accessibilityAddTraits(.isHeader)
                Spacer()
                HStack {
                    Label("\(scrum.attendees.count)", systemImage: "person.3.fill")
                        .accessibilityLabel("\(scrum.attendees.count) attendees")
                    Spacer()
                    Label("\(scrum.lengthMinutes) min.", systemImage: "clock")
                        .labelStyle(.trailingIcon)
                        .accessibilityLabel("\(scrum.lengthMinutes) minute meeting")
                }
                .font(.caption)
            }
            .padding()
            .foregroundColor(scrum.theme.accentColor)
        }
    }
}

#Preview(traits: .fixedLayout(width: 400, height: 60)) {
    let scrum = DailyScrum.sampleData[0]
    return CardView(scrum: scrum)
        .background(scrum.theme.mainColor)
}
