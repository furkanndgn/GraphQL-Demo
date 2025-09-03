//
//  CountriesViewModel.swift
//  GraphQL-Demo
//
//  Created by Furkan Doğan on 27.08.2025.
//

import Foundation
import Combine

@MainActor
final class CountriesViewModel {

    var onUpdate: (() -> Void)?
    private let countryService: CountryProvider
    private var cancellables = Set<AnyCancellable>()

    private var countries: [Country] = []
    @Published var publishedCountries: [Country] = []

    var countryCount: Int {
        countries.count
    }

    init(countryService: CountryProvider) {
        self.countryService = countryService
    }

    func country(at index: Int) -> Country {
        return countries[index]
    }

    func fetchCountries() {
        countryService.fetchCountries { [weak self] result in
            switch result {
            case .success(let countries):
                self?.countries = countries
                self?.onUpdate?()
            case .failure(let error):
                print("Error: \(error)")
            }
        }
    }

    func fetchCountries() async {
        do {
            countries = try await self.countryService.fetchCountries()
        } catch {
            print("Error fetching countries: \(error)")
        }
    }

    func fetchCountriesCombine() {
        countryService.fetchCountries()
            .receive(on: DispatchQueue.main)
            .sink { completion in
                if case let .failure(error) = completion {
                    print("Error fetching countries: \(error)")
                }
            } receiveValue: { [weak self] countries in
                self?.publishedCountries = countries
            }
            .store(in: &cancellables)
    }
}
