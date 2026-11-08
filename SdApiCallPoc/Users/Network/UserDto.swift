//
//  UserDto.swift
//  SdApiCallPoc
//
//  Created by dodd on 08.11.2026.
//

import Foundation

public struct UserDto: Codable
{
    public var id: Int64 = 0
    public var name: String = ""
    public var userName: String = ""
    public var email: String = ""
    
    
    enum keys: String, CodingKey
    {
        case id = "id"
        case name = "name"
        case userName = "username"
        case email = "email"
    }
    
    public init(from decoder: Decoder) throws
    {
        let container = try decoder.container(keyedBy: keys.self)
        id = try container.decode(Int64.self, forKey: .id)
        name = try container.decode(String.self, forKey: .name)
        userName = try container.decode(String.self, forKey: .userName)
        email = try container.decode(String.self, forKey: .email)
    }
}
