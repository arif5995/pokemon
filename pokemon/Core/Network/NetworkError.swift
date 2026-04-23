//
//  NetworkError.swift
//  pokemon
//
//  Created by Muhammad Arif on 23/04/26.
//

import Foundation
enum NetworkError: Error {
    case noInternet
    case decodingError
    case serverError(String)
    case unknown
}
