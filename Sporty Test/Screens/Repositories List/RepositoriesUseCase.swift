//
//  RepositoriesUseCase.swift
//  Sporty Test
//
//  Created by Andrei Busuioc on 18.01.2026.
//

import GitHubAPI

protocol RepositoriesUseCaseProtocol {
    func fetchRepositories(for user: String) async throws -> [Repository]
}


final class RepositoriesUseCase: RepositoriesUseCaseProtocol {
    private let apiService: GitHubAPI


    init(apiService: GitHubAPI =  GitHubAPI(authorisationToken: nil)) {
        self.apiService = apiService
    }

    func fetchRepositories(for user: String) async throws -> [Repository] {
        try await apiService.repositoriesForOrganisation(user).map {
            Repository(
                id: $0.id,
                name: $0.name,
                fullName: $0.fullName,
                description: $0.description,
                starCount: $0.stargazersCount
            )
        }
    }
}
