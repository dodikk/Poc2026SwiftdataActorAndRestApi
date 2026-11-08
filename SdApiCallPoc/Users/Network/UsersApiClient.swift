//
//  UsersApiClient.swift
//  SdApiCallPoc
//
//  Created by dodd on 08.11.2026.
//

import Foundation
import Combine


public actor UsersApiClient
{
    private static var cancelBag = Set<AnyCancellable>()
    
    private init()
    {
        // IDLE
    }
    
    public static func loadUsersAsync() async throws -> Void
    {
        let usersUrlString = "https://jsonplaceholder.typicode.com/users"
        guard let usersUrl = URL(string: usersUrlString)
        else
        {
            throw UsersApiError.noUrl(badUrlString: usersUrlString)
        }
        
        let (rawData, /*response*/_) = try await URLSession.shared.data(from: usersUrl)
        
        let jsonDecoder = JSONDecoder()
        let dtoUserItems = try jsonDecoder.decode([UserDto].self, from: rawData)
        
        // get
        let storageActor = await DataActorFactory.shared.getUsersDataActorBuilder()()
        
        // writes to SwiftData, @Query will be triggered automatically in SwiftUI
        try await storageActor?.inserOrUpdateUsers(dtoUserItems)
    }
    
    public static func loadUsersCombine() throws
    {
        let usersUrlString = "https://jsonplaceholder.typicode.com/users"
        guard let usersUrl = URL(string: usersUrlString)
        else
        {
            throw UsersApiError.noUrl(badUrlString: usersUrlString)
        }
        
        
//        try await withCheckedThrowingContinuation
//        {
//            continuation in
            
            URLSession.shared
                .dataTaskPublisher(for: usersUrl)
                .tryMap(
                {
                    response in
                    
                    let jsonDecoder = JSONDecoder()
                    let dtoUserItems = try jsonDecoder.decode([UserDto].self, from: response.data)
                    
                    return dtoUserItems
                })
                .sink(
                    receiveCompletion:
                    {
                        response in
                        
                        switch response
                        {
                        case .failure(let error):
                            // TODO: uncomment with continuation
                            // continuation.resume(throwing: error)
                            print("[error] decode users: \(error)")
                            break
                        default:
                            break
                        } // switch
                    } // sink.receiveCompletion
                    , receiveValue:
                    {
                        (dtoUserItems: [UserDto]) in

                        Task
                        {
                            // get
                            let storageActor = await UsersStorageActor(
                                modelContainer: DataActorFactory.shared.sharedModelContainer
                            )
                            // await DataActorFactory.shared.getUsersDataActorBuilder()()
                            
                            // writes to SwiftData, @Query will be triggered automatically in SwiftUI
                            try? await storageActor.inserOrUpdateUsers(dtoUserItems)
                            
//                            continuation.resume()
                        }
                    } // sink.receiveValue
                )
                .store(in: &cancelBag)
//        } // await withCheckedContinuation
    } // func loadUsersCombine()
    
    public static func cancelAllCombineOperations()
    {
        cancelBag = Set<AnyCancellable>()
    }
    
} // class
