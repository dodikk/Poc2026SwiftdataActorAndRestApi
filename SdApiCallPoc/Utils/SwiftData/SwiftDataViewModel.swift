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

    public var wrappedValue: VM
    {
        return viewModel
    }

    // SwiftUI calls this function before rendering a view’s body
    // to ensure the view has the most recent value.
    public func update()
    {
        viewModel.update(with: modelContext)
    }
    
    
    public var projectedValue: Binding<VM>
    {
        //
        // https://www.hackingwithswift.com/plus/intermediate-swiftui/creating-a-custom-property-wrapper-using-dynamicproperty
        //
        Binding(
            get:
            {
                wrappedValue
            }
            , set:
            {
                viewModel = $0
            }
        )
    }
}
