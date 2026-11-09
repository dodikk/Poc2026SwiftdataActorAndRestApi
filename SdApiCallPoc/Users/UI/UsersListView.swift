//
//  UsersListView.swift
//  SdApiCallPoc
//
//  Created by dodd on 08.11.2026.
//

import SwiftUI
import SwiftData

public struct UsersListView: View
{
    @Environment(\.modelContext) private var modelContext
    
    // The ContentView still needs its @Query property
    // since that is what causes a view refresh,
    // which in turn runs the update() method of our property wrapper.
    // https://matteomanferdini.com/swiftdata-mvvm/
    //
    @Query private var items: [User]
    
    @SwiftDataViewModel private var viewModel: UsersListVM
    
    public var body: some View
    {
        List
        {
            ForEach(viewModel.items)
            {
                item in

                NavigationLink
                {
                    UserDetailsView(
                          userNameFull: item.name
                        , email: item.email
                    )
                } label:
                {
                    UserSummaryView(userNameFull: item.name)
                }
            }
        }
        .overlay
        {
            if (viewModel.isEmpty)
            {
                Text("No data available").font(.title)
            }
        }
        .task
        {
            do
            {
                try await viewModel.loadUsersAsync()
            }
            catch
            {
                print("[error] [GET users] \(error)")
            }
        }
    }
}

#Preview
{
    UsersListView()
        .modelContainer(
              for: User.self
            , inMemory: true
        )
}
