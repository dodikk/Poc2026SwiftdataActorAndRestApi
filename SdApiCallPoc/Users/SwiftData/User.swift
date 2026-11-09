//
//  User.swift
//  SdApiCallPoc
//
//  Created by dodd on 08.11.2026.
//

import Foundation
import SwiftData

public typealias TUserId = Int64

@Model
public final class User
{
    // https://jsonplaceholder.typicode.com/users
    
    #Unique<User>([\.id])
    public var id: TUserId = 0
    
    public var name: String = ""
    public var userName: String = ""
    public var email: String = ""
    
    public init()
    {
    }
}

extension User: Identifiable
{
}
