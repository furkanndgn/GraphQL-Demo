//
//  CountryServiceApollo.swift
//  GraphQL-Demo
//
//  Created by Furkan Doğan on 28.08.2025.
//

import Foundation
import Apollo
import Countries

final class CountryServiceApollo: CountryProvider {

    private let client: ApolloClient

    init(client: ApolloClient = ApolloClient(url: URL(string: "https://countries.trevorblades.com/")!)) {
        self.client = client
    }

    func fetchCountries(completion: @escaping (Result<[Country], any Error>) -> Void) {
        client.fetch(query: GetCountriesQuery()) { result in
            switch result {
            case .success(let graphQLResult):
                if let countries = graphQLResult.data?.countries.compactMap( { $0 }) {
                    let mapped = countries.map { Country(code: $0.code, name: $0.name, emoji: $0.emoji) }
                    completion(.success(mapped))
                } else if let errors = graphQLResult.errors {
                    completion(.failure(errors.first ?? NSError(domain: "GraphQL", code: -1)))
                }
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
}
