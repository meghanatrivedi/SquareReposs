//
//  RepoListViewModelTests.swift
//  SquareReposs
//
//  Created by Meggi on 22/12/25.
//

import XCTest
@testable import SquareReposs

final class RepoListViewModelTests: XCTestCase {

    final class MockAPIClient: APIClientProtocol {
        func fetchRepositories(
            completion: @escaping (Result<[Repository], APIError>) -> Void
        ) {
            completion(.success([
                Repository(id: 1, name: "TestRepo", description: "Test")
            ]))
        }
    }

    func testFetchRepositoriesSuccess() {
        let viewModel = RepoListViewModel(apiClient: MockAPIClient())

        let expectation = expectation(description: "State Loaded")

        viewModel.onStateChange = { state in
            if case .loaded(let repos) = state {
                XCTAssertEqual(repos.count, 1)
                expectation.fulfill()
            }
        }

        viewModel.fetchRepositories()
        waitForExpectations(timeout: 1)
    }
}
