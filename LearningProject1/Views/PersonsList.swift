//
//  PersonsList.swift
//  LearningProject1
//
//  Created by Ladislav Davídek on 13.08.2025.
//

import Foundation
import SwiftData
import SwiftUI

struct PersonsList: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var persons: [Person]
    
    var body: some View {
        List {
            ForEach(persons) { person in
                let name = PersonTools.getFullName(person)
                Text(name)
            }
        }
        .navigationTitle("Persons")
//        .toolbar {
//            ToolbarItem(placement: .topBarTrailing) {
//                
//            }
//        }
    }
}

#Preview {
    PersonsList()
}
