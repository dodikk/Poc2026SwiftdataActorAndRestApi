//
//  UserDetailsView.swift
//  SdApiCallPoc
//
//  Created by dodd on 08.11.2026.
//

import SwiftUI

public struct UserDetailsView: View
{
    public let userNameFull: String
    public let email: String
    
    public var body: some View
    {
        VStack
        {
            Text(userNameFull).font(.title)
            Text(email).font(.body)
        }
    }
}

#Preview
{
    UserDetailsView(
          userNameFull: "Bo Brandenberg"
        , email: "bo.berg@bb"
    )
}
