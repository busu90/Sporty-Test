import Combine
import GitHubAPI
import MockLiveServer
import SwiftUI
import UIKit

/// A view controller that displays a list of GitHub repositories for the "swiftlang" organization.
final class RepositoriesViewController: UITableViewController {
    private let searchController = UISearchController(searchResultsController: nil)
    private let viewModel: RepositoriesViewModel

    private var dataSource: UITableViewDiffableDataSource<RepositoriesViewModel.Section, Repository>!
    private var cancellables = Set<AnyCancellable>()

    init(viewModel: RepositoriesViewModel) {
        self.viewModel = viewModel

        super.init(style: .insetGrouped)
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        tableView.register(RepositoryTableViewCell.self, forCellReuseIdentifier: "RepositoryCell")
        configureDataSource()
        bindViewModel()
        configureRefreshControl()
        configureSearch()

        searchBarSearchButtonClicked(searchController.searchBar)
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        guard let repository = dataSource.itemIdentifier(for: indexPath) else {
            return
        }

        viewModel.showDetails(for: repository)
    }

    private func configureRefreshControl() {
        let refresh = UIRefreshControl()
        refresh.addTarget(self, action: #selector(didPullToRefresh), for: .valueChanged)
        tableView.refreshControl = refresh
    }

    @objc private func didPullToRefresh() {
        Task { [searchController] in
            let user = searchController.searchBar.text ?? ""
            try? await viewModel.loadRepositories(for: user)
        }
    }

    private func configureDataSource() {
        dataSource = UITableViewDiffableDataSource(
            tableView: tableView
        ) { tableView, indexPath, repository in
            let cell = tableView.dequeueReusableCell(withIdentifier: "RepositoryCell", for: indexPath) as! RepositoryTableViewCell
            cell.name = repository.name
            cell.descriptionText = repository.description
            cell.starCountText = repository.starCount.formatted()
            return cell
        }
    }

    private func bindViewModel() {
        viewModel.$snapshot
            .receive(on: DispatchQueue.main)
            .sink { [weak self] snapshot in
                self?.tableView.refreshControl?.endRefreshing()
                self?.dataSource.apply(snapshot, animatingDifferences: false)
            }
            .store(in: &cancellables)
    }
}

extension RepositoriesViewController: UISearchBarDelegate {
    private func configureSearch() {
        searchController.searchBar.delegate = self
        searchController.obscuresBackgroundDuringPresentation = false
        searchController.searchBar.placeholder = "GitHub User"
        searchController.searchBar.text = "swiftlang"

        navigationItem.searchController = searchController
        navigationItem.hidesSearchBarWhenScrolling = false
    }

    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        title = searchBar.text ?? ""
        tableView.refreshControl?.beginRefreshing()
        didPullToRefresh()
    }
}
