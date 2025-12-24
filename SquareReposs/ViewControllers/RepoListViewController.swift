//
//  RepoListViewController.swift
//  SquareReposs
//
//  Created by Meggi on 22/12/25.
//

import UIKit

final class RepoListViewController: UIViewController {

    private let tableView = UITableView()
    private let activityIndicator = UIActivityIndicatorView(style: .large)
    private let viewModel = RepoListViewModel()

    private var repositories: [Repository] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Square Repos"
        view.backgroundColor = .systemBackground

        setupTableView()
        setupActivityIndicator()
        bindViewModel()
        viewModel.fetchRepositories()
    }

    private func setupTableView() {
        tableView.register(RepoTableViewCell.self,
                           forCellReuseIdentifier: RepoTableViewCell.reuseIdentifier)
        tableView.dataSource = self

        view.addSubview(tableView)
        tableView.frame = view.bounds
    }

    private func setupActivityIndicator() {
        view.addSubview(activityIndicator)
        activityIndicator.center = view.center
    }

    private func bindViewModel() {
        viewModel.onStateChange = { [weak self] state in
            guard let self else { return }

            switch state {
            case .loading:
                self.activityIndicator.startAnimating()

            case .loaded(let repos):
                self.activityIndicator.stopAnimating()
                self.repositories = repos
                self.tableView.reloadData()

            case .error(let message):
                self.activityIndicator.stopAnimating()
                self.showError(message)
            }
        }
    }

    private func showError(_ message: String) {
        let alert = UIAlertController(title: "Error",
                                      message: message,
                                      preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Retry", style: .default) { _ in
            self.viewModel.fetchRepositories()
        })
        present(alert, animated: true)
    }
}

extension RepoListViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        repositories.count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(
            withIdentifier: RepoTableViewCell.reuseIdentifier,
            for: indexPath
        ) as! RepoTableViewCell

        cell.configure(with: repositories[indexPath.row])
        return cell
    }
}
