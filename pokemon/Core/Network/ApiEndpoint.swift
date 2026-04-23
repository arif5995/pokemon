//
//  ApiEndpoint.swift
//  pokemon
//
//  Created by Muhammad Arif on 23/04/26.
//

import Foundation
enum APIEndpoint {
    static let baseURL = "https://pokeapi.co/api/v2"
    
    case pokemonList(page: Int)
    case detailPokemon(id: Int)
    
    var url: String {
        switch self {
        case .pokemonList(let page):
            return "\(APIEndpoint.baseURL)/pokemon?limit=8&offset=\(page)"
        case .detailPokemon(let id):
            return "\(APIEndpoint.baseURL)/pokemon/\(id)"
        }
    }
}
