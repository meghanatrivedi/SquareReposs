//
//  APIClient.swift
//  SquareReposs
//
//  Created by Meggi on 22/12/25.
//

import Foundation

protocol APIClientProtocol {
    func fetchRepositories(completion: @escaping (Result<[Repository], APIError>) -> Void)
}

final class APIClient: APIClientProtocol {
    private let urlString = "https://api.github.com/orgs/square/repos"

    func fetchRepositories(completion: @escaping (Result<[Repository], APIError>) -> Void) {
        guard let url = URL(string: urlString) else {
            completion(.failure(.invalidURL))
            return
        }

        URLSession.shared.dataTask(with: url) { data, _, error in
            if let error = error {
                completion(.failure(.network(error)))
                return
            }

            guard let data = data else {
                completion(.failure(.unknown))
                return
            }

            do {
                let repos = try JSONDecoder().decode([Repository].self, from: data)
                completion(.success(repos))
            } catch {
                completion(.failure(.decoding))
            }
        }.resume()
    }
}
