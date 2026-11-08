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
                    Text(
                        "Item at \(item.timestamp, format: Date.FormatStyle(date: .numeric, time: .standard))")
                } label: {
                    Text(
                          item.timestamp
                        , format: Date.FormatStyle(date: .numeric, time: .standard)
                    )
                }
            }
//                .onDelete(perform: deleteItems)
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
              for: Item.self
            , inMemory: true
        )
}
