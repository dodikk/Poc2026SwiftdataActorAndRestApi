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
//                .onDelete(perform: deleteItems)
        }
        .task
        {
            do
            {
                try await UsersApiClient.loadUsersAsync()
            }
            catch
            {
                print("[error] [GET users] \(error)")
            }
        }
        
//            .toolbar
//            {
//                ToolbarItem(placement: .navigationBarTrailing)
//                {
//                    EditButton()
//                }
//                ToolbarItem
//                {
//                    Button(action: addItem)
//                    {
//                        Label("Add Item", systemImage: "plus")
//                    }
//                }
//            }
    }
    
    
    
    //    private func addItem()
    //    {
    //        withAnimation
    //        {
    //            let newItem = Item(timestamp: Date())
    //            modelContext.insert(newItem)
    //        }
    //    }
    //
    //    private func deleteItems(offsets: IndexSet)
    //    {
    //        withAnimation
    //        {
    //            for index in offsets
    //            {
    //                modelContext.delete(items[index])
    //            }
    //        }
    //    }
    
}

#Preview
{
    UsersListView()
        .modelContainer(
              for: User.self
            , inMemory: true
        )
}
