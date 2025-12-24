//
//  RepoListViewModel.swift
//  SquareReposs
//
//  Created by Meggi on 22/12/25.
//

import Foundation

final class RepoListViewModel {

    enum State {
        case loading
        case loaded([Repository])
        case error(String)
    }

    private let apiClient: APIClientProtocol
    private(set) var state: State = .loading {
        didSet { onStateChange?(state) }
    }

    var onStateChange: ((State) -> Void)?

    init(apiClient: APIClientProtocol = APIClient()) {
        self.apiClient = apiClient
    }

    func fetchRepositories() {
        state = .loading
        apiClient.fetchRepositories { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success(let repos):
                    self?.state = .loaded(repos)
                case .failure:
                    self?.state = .error("Failed to load repositories.")
                }
            }
        }
    }
}
