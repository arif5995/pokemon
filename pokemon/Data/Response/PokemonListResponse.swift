//
//  PokemonItemResponse.swift
//  pokemon
//
//  Created by Muhammad Arif on 23/04/26.
//

import Foundation

// MARK: - PokemonListResponse
struct PokemonListResponse: Decodable {
    let count: Int
    let next: String?
    let previous: String?
    let results: [PokemonEntry]
}

// MARK: - PokemonEntry
struct PokemonEntry: Decodable, Identifiable, Equatable {
    var id: String { name }
    let name: String
    let url: String
    
    var pokemonId: String {
        return url.split(separator: "/").last?.description ?? ""
    }
    
    var imageUrl: String {
        return "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/\(pokemonId).png"
    }
}


extension PokemonEntry {
    var mapToEntity: PokemonListEntity {
        // 'self' merujuk pada PokemonEntry itu sendiri
        let id = self.url.split(separator: "/").last?.description ?? UUID().uuidString
        
        return PokemonListEntity(
            id: id,
            name: self.name,
            detailUrl: self.url
        )
    }
}
