//
//  NetworkManager.swift
//  GraphQL-Demo
//
//  Created by Furkan Doğan on 27.08.2025.
//

import Foundation

final class NetworkManager {

    static let shared = NetworkManager()

    private init() {}

    func fetch<T: Decodable>(_ request: URLRequest, completion: @escaping (Result<T, Error>) -> Void) {
        URLSession.shared.dataTask(with: request) { data, response, error in
            if let error {
                completion(.failure(error))
                return
            }

            guard let data else { return }
            do {
                let decodedData = try JSONDecoder().decode(APIResponse<T>.self, from: data)
                completion(.success(decodedData.data))
            } catch {
                completion(.failure(error))
            }
        }
        .resume()
    }
}

// MARK: - async/await version
extension NetworkManager {
    func fetch(_ request: URLRequest) async throws -> APIResponse<Countries> {
        let (data, _) = try await URLSession.shared.data(for: request)
        return try JSONDecoder().decode(APIResponse<Countries>.self, from: data)
    }
}
