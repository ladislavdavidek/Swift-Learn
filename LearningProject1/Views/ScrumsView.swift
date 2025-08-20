//
//  ScrumsView.swift
//  LearningProject1
//
//  Created by Ladislav Davídek on 12.08.2025.
//

import SwiftUI
import SwiftData

struct ScrumsView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var scrums: [DailyScrum]
    
    var body: some View {
        List(scrums) { scrum in
            NavigationLink(destination: ScrumDetailView(scrum: scrum)) {
                CardView(scrum: scrum)
                    .frame(maxHeight: 48)
                    .listRowBackground(scrum.theme.mainColor)
            }
        }
        .navigationTitle("Daily Scrums")
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                EditButton()
            }
            ToolbarItem {
                Button(action: addItem) {
                    Label("Add Item", systemImage: "plus")
                }
            }
        }
    }
    
    private func addItem() {
        withAnimation {
            modelContext.insert(DailyScrum.emptyScrum)
        }
    }
    
    private func deleteItems(offsets: IndexSet) {
        withAnimation {
            for index in offsets {
                modelContext.delete(scrums[index])
            }
        }
    }
}

#Preview {
    ScrumsView()
        .modelContainer(for: DailyScrum.self, inMemory: true)
}
