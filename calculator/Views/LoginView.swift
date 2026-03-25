//
//  LoginView.swift
//  calculator
//
//  Created by Lesya Petushok on 12.03.26.
//

import SwiftUI

struct LoginView: View {
    @State private var password: String = ""
    @State public var switchToMain: Bool = false
    let FormConstant = 40
    @Binding var isLoggedIn: Bool
    var body: some View {
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    LoginView(isLoggedIn: )
}
