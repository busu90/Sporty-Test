//
//  AccessTokenCoordinator.swift
//  Sporty Test
//
//  Created by Andrei Busuioc on 18.01.2026.
//

import GitHubAPI
import MockLiveServer
import UIKit

protocol AccessTokenCoordinatorProtocol {
    var viewController: UIViewController? { get set }

    func showRepositories(using token: String?)
}

final class AccessTokenCoordinator: AccessTokenCoordinatorProtocol {
    private var gitHubAPI: GitHubAPI!
    private let mockLiveServer = MockLiveServer()

    weak var viewController: UIViewController?

    func showRepositories(using token: String?) {
        gitHubAPI = GitHubAPI(authorisationToken: token)
        let coordinator = RepositoriesCoordinator(gitHubAPI: gitHubAPI)
        let viewModel = RepositoriesViewModel(
            coordinator: coordinator,
            reposUseCase: RepositoriesUseCase(apiService: gitHubAPI),
            mockServer: mockLiveServer
        )
        let reposController = RepositoriesViewController(viewModel: viewModel)
        coordinator.viewController = reposController
        viewController?.show(reposController, sender: self)
    }
}
