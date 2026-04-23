//
//  PokemonModel.swift
//  pokemon
//
//  Created by Muhammad Arif on 23/04/26.
//

import Foundation
struct PokemonModel: Identifiable, Equatable {
    let id: String
    let name: String
    
    // Syarat: Pokemon Types (Tipe elemen seperti Fire, Water, dll)
    let pokemonType: String?
    
    // Syarat: evolvesFrom (Evolusi asal)
    // Catatan: Pastikan field ini ada di JSON API yang Anda pakai
    let evolvesFrom: String?
    
    // Syarat: Details (Data tambahan untuk halaman detail)
    let hp: String?
    let stage: String?
    let attacks: [String]?
    let setName: String
    let rarity: String?
    
    // Syarat: with images
    // Gunakan URL yang paling sesuai dengan kebutuhan (200px untuk list, original untuk detail)
    let imageUrl: String?
    let imageCdnUrl200: String?
    let imageCdnUrl800: String?

    // CodingKeys untuk menyesuaikan jika nama field di JSON berbeda dengan di Swift
    enum CodingKeys: String, CodingKey {
        case id, name, hp, stage, attacks, setName, rarity
        case pokemonType, evolvesFrom
        case imageUrl, imageCdnUrl200, imageCdnUrl800
    }
}

extension PokemonModel {
    func toEntity() -> PokemonEntity {
        return PokemonEntity(id: id, name: name, types: pokemonType ?? "unknown", evolvesFrom: evolvesFrom ?? "unknown", hp: hp ?? "unknown", imageUrl: imageUrl ?? "", highResImageUrl: imageCdnUrl800 ?? "", attacks: attacks ?? [])
    }
}


