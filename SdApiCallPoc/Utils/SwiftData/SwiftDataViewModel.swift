//
//  SwiftDataViewModel.swift
//  SdApiCallPoc
//
//  Created by dodd on 09.11.2026.
//

import Foundation
import SwiftData
import SwiftUI


@propertyWrapper
struct SwiftDataViewModel<VM>: DynamicProperty
where VM: ContextReferencing
{
    //
    // https://matteomanferdini.com/swiftdata-mvvm/
    //
    
    @State var viewModel = VM()
    @Environment(\.modelContext) private var modelContext

    var wrappedValue: VM
    {
        return viewModel
    }

    func update()
    {
        viewModel.update(with: modelContext)
    }
}
