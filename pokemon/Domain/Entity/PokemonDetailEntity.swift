//
//  PokemonDetailEntity.swift
//  pokemon
//
//  Created by Muhammad Arif on 23/04/26.
//

import Foundation

struct PokemonDetailEntity: Identifiable {
    let id: Int
    let name: String
    let imageUrl: String
    
    // Informasi Fisik (Sudah dikonversi ke satuan umum)
    let weight: String // Contoh: "6.0 KG"
    let height: String // Contoh: "0.7 M"
    
    // List data yang sudah diformat
    let types: [String]
    let abilities: [String]
    let stats: [PokemonStatEntity]
    
    // Relasi Evolusi (Requirement Hanabank)
    var evolvesFrom: String?
    
    var displayName: String {
        name.capitalized
    }
    
    var formattedId: String {
        String(format: "#%03d", id)
    }
}

// Sub-entity untuk mengelola statistik agar mudah ditampilkan di ProgressView
struct PokemonStatEntity: Identifiable {
    var id: String { name }
    let name: String
    let value: Int
    
    // Nilai progress (0.0 - 1.0) untuk SwiftUI ProgressView
    var progressValue: Double {
        return Double(value) / 150.0 // Asumsi max stat 150
    }
    
    // Label singkat (misal: "HP", "ATK", "DEF")
    var shortName: String {
        switch name.lowercased() {
        case "special-attack": return "SP.ATK"
        case "special-defense": return "SP.DEF"
        case "hp": return "HP"
        case "attack": return "ATK"
        case "defense": return "DEF"
        case "speed": return "SPD"
        default: return name.uppercased()
        }
    }
}
