//
//  ContentView.swift
//  SdApiCallPoc
//
//  Created by dodd on 08.11.2026.
//

import SwiftUI
import SwiftData

struct ContentView: View
{
    var body: some View
    {
        NavigationSplitView
        {
            UsersListView()
        } detail:
        {
            Text("Select an item")
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(
              for: User.self
            , inMemory: true
        )
}
