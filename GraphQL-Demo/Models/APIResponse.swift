//
//  APIResponse.swift
//  GraphQL-Demo
//
//  Created by Furkan Doğan on 27.08.2025.
//

import Foundation

struct APIResponse<T: Decodable>: Decodable {
    let data: T
}
