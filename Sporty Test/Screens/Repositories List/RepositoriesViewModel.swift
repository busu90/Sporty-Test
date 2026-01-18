//
//  RepositoriesViewModel.swift
//  Sporty Test
//
//  Created by Andrei Busuioc on 18.01.2026.
//

import Combine
import UIKit
import MockLiveServer

final class RepositoriesViewModel {
    enum Section {
        case main
    }

    private let coordinator: RepositoriesCoordinatorProtocol
    private let reposUseCase: RepositoriesUseCaseProtocol
    private let mockServer: MockLiveServer
    private var repositories: [Repository] = []
    private var cancellables = Set<AnyCancellable>()

    @Published private(set) var snapshot: NSDiffableDataSourceSnapshot<Section, Repository> = .init()

    init(
        coordinator: RepositoriesCoordinatorProtocol,
        reposUseCase: RepositoriesUseCaseProtocol = RepositoriesUseCase(),
        mockServer: MockLiveServer = MockLiveServer()
    ) {
        self.coordinator = coordinator
        self.reposUseCase = reposUseCase
        self.mockServer = mockServer
    }

    func loadRepositories(for user: String) async throws {
        cancellables.removeAll()
        repositories = try await reposUseCase.fetchRepositories(for: user)
        rebuildSnapshot()
        for repo in repositories {
            try await updateStars(for: repo)
        }
    }

    func showDetails(for repository: Repository) {
        coordinator.showRepositoryDetails(for: repository)
    }

    private func updateStars(for repository: Repository) async throws {
        try await mockServer.subscribeToRepo(
            repoId: repository.id,
            currentStars: repository.starCount
        ) { [weak self] newStars in
            self?.updateStars(for: repository, to: newStars)
        }
        .store(in: &cancellables)
    }

    private func updateStars(for repository: Repository, to newStars: Int) {
        DispatchQueue.main.async {
            guard let index = self.repositories.firstIndex(where: { $0.id == repository.id }) else { return }
            self.repositories[index] = self.repositories[index].updatingStarCount(newStars)
            self.rebuildSnapshot()
        }
    }

    private func rebuildSnapshot() {
        var snapshot = NSDiffableDataSourceSnapshot<Section, Repository>()
        snapshot.appendSections([.main])
        snapshot.appendItems(repositories)
        self.snapshot = snapshot
    }
}
