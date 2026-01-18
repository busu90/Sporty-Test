//
//  AccessTokenViewModel.swift
//  Sporty Test
//
//  Created by Andrei Busuioc on 18.01.2026.
//

import Combine

final class AccessTokenViewModel: ObservableObject {
    private let coordinator: AccessTokenCoordinatorProtocol

    @Published var accessToken: String = ""

    init(coordinator: AccessTokenCoordinatorProtocol) {
        self.coordinator = coordinator
    }

    func submit() {
        let trimmed = accessToken.trimmingCharacters(in: .whitespacesAndNewlines)

        coordinator.showRepositories(using: trimmed.isEmpty ? nil : trimmed)
    }
}
