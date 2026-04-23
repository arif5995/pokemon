//
//  PokemonEntity.swift
//  pokemon
//
//  Created by Muhammad Arif on 11/04/26.
//

import Foundation

// Entity yang digunakan di View / UI
struct PokemonEntity: Identifiable, Equatable {
    let id: String
    let name: String
    let types: String // Digabung menjadi string untuk mempermudah pencarian/tampilan
    let evolvesFrom: String
    let hp: String
    let imageUrl: String?
    let highResImageUrl: String?
    let attacks: [String]

}


