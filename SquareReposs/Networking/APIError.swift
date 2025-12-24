//
//  APIError.swift
//  SquareReposs
//
//  Created by Meggi on 22/12/25.
//

import Foundation

enum APIError: Error {
    case invalidURL
    case network(Error)
    case decoding
    case unknown
}
