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
    //
    // TODO: customize queries in init()
    //
    @Environment(\.modelContext) private var modelContext
    @Query private var items: [User]
    
    public var body: some View
    {
        List
        {
            ForEach(items)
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
            if (items.isEmpty)
            {
                Text("No data available").font(.caption)
            }
        }
//        .task
//        {
//            do
//            {
//                try await UsersApiClient.loadUsersAsync()
//            }
//            catch
//            {
//                print("[error] [GET users] \(error)")
//            }
//        }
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
