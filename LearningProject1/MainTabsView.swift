//
//  MainTabsView.swift
//  LearningProject1
//
//  Created by Ladislav Davídek on 12.08.2025.
//

import SwiftUI

struct MainTabsView: View {
    var body: some View {
        TabView {
            NavigationStack {
                ScrumsView()
            }
            .tabItem {
                Image(systemName: "house")
                Text("First")
            }
            
            NavigationStack {
                SettingsListView()
            }
            .tabItem {
                Image(systemName: "gearshape")
                Text("Settings")
            }
        }
    }
}

#Preview {
    MainTabsView()
}
