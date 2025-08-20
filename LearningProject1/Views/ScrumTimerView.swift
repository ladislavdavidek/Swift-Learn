//
//  ScrumTimerView.swift
//  LearningProject1
//
//  Created by Ladislav Davídek on 12.08.2025.
//

import SwiftUI

struct ScrumTimerView: View {
    var body: some View {
        VStack {
            ProgressView(value: 45, total: 100)
            HStack {
                VStack(alignment: .leading) {
                    Text("Time Elapsed")
                        .font(.caption)
                    Label("45", systemImage: "clock")
                }
                Spacer()
                VStack(alignment: .trailing) {
                    Text("Time Remaining")
                        .font(.caption)
                    Label("55", systemImage: "clock")
                }
            }
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("Time Remaining")
            .accessibilityValue("10 Minutes")
            
            Circle()
                .strokeBorder(lineWidth: 24)
            
            HStack {
                Text("Speaker 1 of 3")
                Spacer()
                Button (action: {}) {
                    Image(systemName: "forward.fill")
                }
                .accessibilityLabel("Next speaker")
            }
        }
        .padding()
    }
}

#Preview {
    ScrumTimerView()
}
