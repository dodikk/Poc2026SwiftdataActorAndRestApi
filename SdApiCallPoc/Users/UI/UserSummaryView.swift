//
//  UserSummaryView.swift
//  SdApiCallPoc
//
//  Created by dodd on 08.11.2026.
//

import SwiftUI

public struct UserSummaryView: View
{
    public let userNameFull: String
    
    public var body: some View
    {
        Text(userNameFull).font(.title)
    }
}

#Preview
{
    UserSummaryView(userNameFull: "Santa Klauss")
}
