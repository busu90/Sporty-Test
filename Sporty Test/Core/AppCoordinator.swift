import GitHubAPI
import MockLiveServer
import SwiftUI
import UIKit

@MainActor
final class AppCoordinator {
    private let window: UIWindow

    init(window: UIWindow) {
        self.window = window
    }

    func start() {
        let coordinator = AccessTokenCoordinator()
        let viewModel = AccessTokenViewModel(coordinator: coordinator)
        let viewController = UIHostingController(rootView: AccessTokenView(viewModel: viewModel))
        coordinator.viewController = viewController
        window.rootViewController = UINavigationController(rootViewController: viewController)
        window.makeKeyAndVisible()
    }
}
