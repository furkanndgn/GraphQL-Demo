//
//  CountriesViewModel.swift
//  GraphQL-Demo
//
//  Created by Furkan Doğan on 27.08.2025.
//

import Foundation

final class CountriesViewModel {
    
    var onUpdate: (() -> Void)?
    private let countryService: CountryProvider
    
    private var countries: [Country] = []
    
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
}
