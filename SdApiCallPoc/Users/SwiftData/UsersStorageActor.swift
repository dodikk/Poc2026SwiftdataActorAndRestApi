//
//  UsersStorageActor.swift
//  SdApiCallPoc
//
//  Created by dodd on 08.11.2026.
//

import Foundation
import SwiftData



@ModelActor
public actor UsersStorageActor
{
    public func inserOrUpdateUsers(_ users: Array<UserDto>) throws
    {
        let dtoIds = users.map { $0.id }
        let existingUsersManaged = try fetchMultipleUsersByIds(dtoIds)
        
        let existingIds = existingUsersManaged.map { $0.id }
        let existingDtos  = users.filter {  existingIds.contains($0.id) }
        let needToAddDtos = users.filter { !existingIds.contains($0.id) }

        for singleId in existingIds
        {
            // TODO: optimize lookup with dictionaries or hashMaps
            if let managedUser = existingUsersManaged.first(where: { $0.id == singleId })
             , let dtoUser = existingDtos.first(where: { $0.id == singleId })
            {
                managedUser.email    = dtoUser.email
                managedUser.name     = dtoUser.name
                managedUser.userName = dtoUser.userName
            }
        }
        
        for singleDto in needToAddDtos
        {
            let tmpUserRecord = User()
            tmpUserRecord.id       = singleDto.id
            tmpUserRecord.email    = singleDto.email
            tmpUserRecord.name     = singleDto.name
            tmpUserRecord.userName = singleDto.userName
            
            modelContext.insert(tmpUserRecord)
        }
        
        try modelContext.save()
    }
    
    fileprivate func fetchMultipleUsersByIds(
        _ multipleIds: Array<TUserId>
    )
    throws
    -> Array<User>
    {
        return try modelContext.fetch(
            FetchDescriptor<User>(
                predicate: #Predicate { multipleIds.contains($0.id) }
            )
        )
    }
} // actor
