//
//  ContextReferencing.swift
//  SdApiCallPoc
//
//  Created by dodd on 09.11.2026.
//

import Foundation
import SwiftData

public protocol ContextReferencing
{
    init()
    func update(with modelContext: ModelContext)
}
