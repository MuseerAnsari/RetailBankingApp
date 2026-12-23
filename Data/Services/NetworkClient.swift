//
//  NetworkClient.swift
//  RetailBankingApp
//
//  Created by Museer Ansari on 23/12/26.
//

import Foundation

/// Provides reusable HTTP networking functionality.
final class NetworkClient {

    private let session: URLSession

    init(session: URLSession = .shared) {
        self.session = session
    }

    /// Executes a GET request and decodes the response.
    func get<T: Decodable>(from url: URL, as type: T.Type) async throws -> T {

        let request = URLRequest(url: url)

        // Execute the HTTP request asynchronously.
        let (data, response) = try await session.data(
            for: request
        )

        // Ensure the server returned a valid HTTP response.
        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }

        // Accept successful HTTP status codes only.
        guard (200...299).contains(httpResponse.statusCode) else {
            throw NetworkError.httpError(
                statusCode: httpResponse.statusCode
            )
        }

        // Convert JSON data into the requested Swift model.
        do {
            return try JSONDecoder().decode(T.self, from: data)
        } catch {
            throw NetworkError.decodingFailed
        }
    }
}

/// Represents networking-related failures.
enum NetworkError: LocalizedError {

    case invalidURL
    case invalidResponse
    case httpError(statusCode: Int)
    case decodingFailed

    var errorDescription: String? {

        switch self {

        case .invalidURL:
            return "Invalid API URL."

        case .invalidResponse:
            return "Invalid server response."

        case .httpError(let statusCode):
            return "Server error: \(statusCode)."

        case .decodingFailed:
            return "Unable to process server response."
        }
    }
}

