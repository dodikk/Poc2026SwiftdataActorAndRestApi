//
//  User.swift
//  SdApiCallPoc
//
//  Created by dodd on 08.11.2026.
//

import Foundation
import SwiftData

@Model
final class User
{
    // https://jsonplaceholder.typicode.com/users
    
    public var id: Int64 = 0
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
