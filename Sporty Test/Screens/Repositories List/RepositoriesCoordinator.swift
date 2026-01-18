//
//  RepositoriesCoordinator.swift
//  Sporty Test
//
//  Created by Andrei Busuioc on 18.01.2026.
//

import GitHubAPI
import UIKit

protocol RepositoriesCoordinatorProtocol {
    var viewController: UIViewController? { get set }

    func showRepositoryDetails(for repository: Repository)
}

final class RepositoriesCoordinator: RepositoriesCoordinatorProtocol {
    private let gitHubAPI: GitHubAPI

    weak var viewController: UIViewController?

    init(
        gitHubAPI: GitHubAPI,
        viewController: UIViewController? = nil
    ) {
        self.gitHubAPI = gitHubAPI
        self.viewController = viewController
    }

    func showRepositoryDetails(for repository: Repository) {
        let nextViewController = RepositoryViewController(
            minimalRepository: repository,
            gitHubAPI: gitHubAPI
        )

        viewController?.show(nextViewController, sender: self)
    }
}
