//
//  UsersApiError.swift
//  SdApiCallPoc
//
//  Created by dodd on 08.11.2026.
//

import Foundation


public enum UsersApiError: Error
{
    case noUrl(badUrlString: String)
    case custom(innerError: Error)
    
    case decodeFailed
}
