//
//  CountryService.swift
//  GraphQL-Demo
//
//  Created by Furkan Doğan on 27.08.2025.
//

import Foundation

protocol CountryProvider {
    func fetchCountries(completion: @escaping (Result<[Country], Error>) -> Void)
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
}
