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
    @Environment(\.modelContext)
    private var modelContext
    
    // The ContentView still needs its @Query property
    // since that is what causes a view refresh,
    // which in turn runs the update() method of our property wrapper.
    // https://matteomanferdini.com/swiftdata-mvvm/
    //
    @Query
    private var items: [User]
    
    @SwiftDataViewModel
    private var viewModel: UsersListVM
    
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
        .refreshable
        {
            await viewModel.loadUsersAsync()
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
            await viewModel.loadUsersAsync()  
        }
        .alert(
            "Loading Error"
            , isPresented: $viewModel.isShowingAlert
            , actions:
            {
                Button("Ok", role: .cancel)
                {
                    // just dismiss, no custom side effects
                }
            }
        )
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
