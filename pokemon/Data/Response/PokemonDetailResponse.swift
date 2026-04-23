//
//  PokemonResponse.swift
//  pokemon
//
//  Created by Muhammad Arif on 23/04/26.
//

import Foundation

// MARK: - PokemonDetailResponse
struct PokemonDetailResponse: Decodable {
    let id: Int
    let name: String
    let height: Int
    let weight: Int
    let stats: [StatElement]
    let types: [TypeElement]
    let abilities: [AbilityElement]
}

struct StatElement: Decodable {
    let base_stat: Int
    let stat: NameUrl
}

struct TypeElement: Decodable {
    let type: NameUrl
}

struct AbilityElement: Decodable {
    let ability: NameUrl
    let is_hidden: Bool
}

struct NameUrl: Decodable {
    let name: String
    let url: String
}

extension PokemonDetailResponse {
    var toEntity: PokemonDetailEntity {
        let statsEntity = self.stats.map {
            PokemonStatEntity(name: $0.stat.name, value: $0.base_stat)
        }
        
        let typeNames = self.types.map { $0.type.name.capitalized }
        let abilityNames = self.abilities.map { $0.ability.name.capitalized }
        
        return PokemonDetailEntity(
            id: self.id,
            name: self.name,
            imageUrl: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/\(self.id).png",
            // Konversi: hectograms ke KG (bagi 10), decimetres ke M (bagi 10)
            weight: String(format: "%.1f KG", Double(self.weight) / 10.0),
            height: String(format: "%.1f M", Double(self.height) / 10.0),
            types: typeNames,
            abilities: abilityNames,
            stats: statsEntity
        )
    }
}
