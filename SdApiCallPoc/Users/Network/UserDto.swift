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
}
