//
//  CountryService.swift
//  GraphQL-Demo
//
//  Created by Furkan Doğan on 27.08.2025.
//

import Foundation
import Combine

protocol CountryProvider {
    func fetchCountries(completion: @escaping (Result<[Country], Error>) -> Void)
    func fetchCountries() async throws -> [Country]
    func fetchCountries() -> AnyPublisher<[Country], Error>
}

final class CountryService: CountryProvider {

    private let url = URL(string: "https://countries.trevorblades.com/")!
    private let manager = NetworkManager.shared

    func fetchCountries(completion: @escaping (Result<[Country], any Error>) -> Void) {
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")

        let query = """
            {
                countries {
                    code
                    name
                    emoji
                }
            }
            """

        let body: [String: Any] = ["query": query]
        request.httpBody = try? JSONSerialization.data(withJSONObject: body)
        manager.fetch(request) { (result: Result<Countries, Error>) in
            switch result {
            case .success(let data):
                completion(.success(data.countries))
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }

    func fetchCountries() async throws -> [Country] {

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")
        
        let query = """
            {
                countries {
                    code
                    name
                    emoji
                }
            }
            """

        let body: [String: Any] = ["query": query]
        request.httpBody = try? JSONSerialization.data(withJSONObject: body)
        let response = try await manager.fetch(request)
        return response.data.countries
    }

    func fetchCountries() -> AnyPublisher<[Country], any Error> {

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")

        let query = """
            {
                countries {
                    code
                    name
                    emoji
                }
            }
            """

        let body: [String: Any] = ["query": query]
        request.httpBody = try? JSONSerialization.data(withJSONObject: body)
        return Future<[Country], Error> { [weak self] promise in
            self?.manager.fetch(request) { (result: Result<Countries, Error>) in
                switch result {
                case .success(let data):
                    promise(.success(data.countries))
                case .failure(let error):
                    promise(.failure(error))
                }
            }
        }
        .eraseToAnyPublisher()
    }
}
