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

        // Execute the HTTP request asynchronously and normalize transport failures.
        let (data, response): (Data, URLResponse)
        do {
            (data, response) = try await session.data(for: request)
        } catch is CancellationError {
            throw CancellationError()
        } catch let error as URLError {
            switch error.code {
            case .cancelled:
                throw CancellationError()
            case .timedOut:
                throw NetworkError.timedOut
            case .notConnectedToInternet, .networkConnectionLost,
                 .cannotFindHost, .cannotConnectToHost:
                throw NetworkError.unavailable
            default:
                throw NetworkError.requestFailed
            }
        } catch {
            throw NetworkError.requestFailed
        }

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
    case unavailable
    case timedOut
    case requestFailed
    case httpError(statusCode: Int)
    case decodingFailed

    var errorDescription: String? {

        switch self {

        case .invalidURL:
            return "Invalid API URL."

        case .invalidResponse:
            return "Invalid server response."

        case .unavailable:
            return "No internet connection. Check your connection and try again."

        case .timedOut:
            return "The request timed out. Please try again."

        case .requestFailed:
            return "Unable to connect to the server. Please try again."

        case .httpError(let statusCode):
            return "Server error: \(statusCode)."

        case .decodingFailed:
            return "Unable to process server response."
        }
    }
}

