//
//  UsersRootView.swift
//  SdApiCallPoc
//
//  Created by dodd on 08.11.2026.
//

import SwiftUI
import SwiftData

public struct UsersRootView: View
{
    public var body: some View
    {
        NavigationSplitView
        {
            VStack
            {
                // loaderButtons
                UsersListView()
            }
        } detail:
        {
            Text("Select an item")
        }
    }
    
    @ViewBuilder
    private var loaderButtons: some View
    {
        HStack
        {
            buttonForAsync
            buttonForCombine
        }
    }
    
    @ViewBuilder
    private var buttonForAsync: some View
    {
        Button(
              role: .confirm
            , action:
            {
                Task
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
            }
            , label:
            {
                Text("Load Async")
                    .font(.title2)
                    .frame(maxWidth: .infinity)
            }
        )
        .buttonStyle(.borderedProminent)
        .frame(maxWidth: .infinity)
        .padding(.leading, 10)
    }

    @ViewBuilder
    private var buttonForCombine: some View
    {
        Button(
              role: .confirm
            , action:
                {
                    Task
                    {
                        do
                        {
                            try UsersApiClient.loadUsersCombine()
                        }
                        catch
                        {
                            print("[error] [GET users] \(error)")
                        }
                    }
                }
            , label:
            {
                Text("Load Combine")
                    .font(.title2)
                    .frame(maxWidth: .infinity)
            }
        )
        .buttonStyle(.borderedProminent)
        .frame(maxWidth: .infinity)
        .padding(.trailing, 10)
    }
}

#Preview {
    UsersRootView()
        .modelContainer(
              for: User.self
            , inMemory: true
        )
}
