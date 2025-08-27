//
//  Countries.swift
//  GraphQL-Demo
//
//  Created by Furkan Doğan on 27.08.2025.
//

import Foundation

struct Countries: Decodable {
    let countries: [Country]
}

struct Country: Decodable {
    let code: String
    let name: String
    let emoji: String
}
