//
//  UsersListVM.swift
//  SdApiCallPoc
//
//  Created by dodd on 09.11.2026.
//

import Foundation
import SwiftUI
import SwiftData

@Observable
public final class UsersListVM: ContextReferencing
{
    public private(set) var items: [User] = []
    private var modelContext: ModelContext?
    
    public var isEmpty: Bool
    {
        items.isEmpty
    }
    
    public private(set) var loaderError: Error? = nil
    public var isShowingAlert: Bool = false
    
    public init()
    {
    }
    
    public func update(with modelContext: ModelContext)
    {
        // called by SwiftUI during re-render
        // via DynamicProperty.update() of @SwiftDataViewModel
        
        self.modelContext = modelContext
        
        let querySelectAllUsers = FetchDescriptor<User>(predicate: .true)
        let persistedItems = try? modelContext.fetch(querySelectAllUsers)
        self.items = persistedItems ?? []
    }
    
    @MainActor
    public func loadUsersAsync() async -> Void
    {
        do
        {
            try await UsersApiClient.loadUsersAsync()
            loaderError = nil
            isShowingAlert = false
        }
        catch
        {
            print("[error] [GET users] \(error)")
            loaderError = error
            isShowingAlert = true
        }
    }
    
    public func loadUsersCombine() throws
    {
        // TODO: store UsersApiClient.cancelBag in this ViewModel
        try UsersApiClient.loadUsersCombine()
    }
    
} // class
