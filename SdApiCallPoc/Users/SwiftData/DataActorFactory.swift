//
//  DataActorFactory.swift
//  SdApiCallPoc
//
//  Created by dodd on 08.11.2026.
//

import Foundation
import SwiftData
import SwiftUI


public typealias fBuildDataActorBackground = @Sendable () async -> UsersStorageActor?
public typealias fBuildDataActorMain = @Sendable @MainActor () async -> UsersStorageActor?


public final class DataActorFactory: Sendable
{
    public static let shared = DataActorFactory()
    public init()
    {
    }  
    
    public let sharedModelContainer: ModelContainer =
    {
        let schema = Schema([User.self])
        let modelConfiguration = ModelConfiguration(
              schema: schema
            , isStoredInMemoryOnly: false
        )

        do
        {
            return try ModelContainer(
                  for: schema
                , configurations: [modelConfiguration]
            )
        }
        catch
        {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    public let previewContainer: ModelContainer =
    {
        let schema = Schema([User.self])
        let modelConfiguration = ModelConfiguration(
              schema: schema
            , isStoredInMemoryOnly: true
        )
        do
        {
            return try ModelContainer(
                  for: schema
                , configurations: [modelConfiguration]
            )
        }
        catch
        {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()
    
    public func getUsersDataActorBuilder(
        preview: Bool = false
    ) -> fBuildDataActorBackground
    {
        let container = preview ? previewContainer : sharedModelContainer
        return { UsersStorageActor(modelContainer: container) }
    }
}
