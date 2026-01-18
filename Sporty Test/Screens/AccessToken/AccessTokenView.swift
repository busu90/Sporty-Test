//
//  AccessTokenViewController.swift
//  Sporty Test
//
//  Created by Andrei Busuioc on 18.01.2026.
//

import SwiftUI

struct AccessTokenView: View {
    @StateObject var viewModel: AccessTokenViewModel

    var body: some View {
        VStack(spacing: 16) {
            TextField("Access Token", text: $viewModel.accessToken)
                .textFieldStyle(.roundedBorder)
                .autocapitalization(.none)
                .disableAutocorrection(true)

            Button("Submit") {
                viewModel.submit()
            }
            .buttonStyle(.borderedProminent)
        }
        .padding(24)
        .navigationTitle("Enter Token")
    }
}
