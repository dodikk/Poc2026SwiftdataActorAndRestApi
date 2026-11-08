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
    public var timestamp: Date
    
    public init(timestamp: Date)
    {
        self.timestamp = timestamp
    }
}
