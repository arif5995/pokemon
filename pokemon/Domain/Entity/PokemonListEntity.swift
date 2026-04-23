//
//  PokemonListEntity.swift
//  pokemon
//
//  Created by Muhammad Arif on 23/04/26.
//

import Foundation

struct PokemonListEntity: Identifiable, Equatable {
    let id: String         // Diambil dari hasil parsing URL
    let name: String       // Nama Pokemon (Capitalized untuk UI)
    let detailUrl: String  // URL untuk fetch detail (Type & Evolution)
    
    // Syarat: with images
    // Menggunakan official-artwork berkualitas tinggi
    var imageUrl: String {
        return "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/\(id).png"
    }

    
    // Nama yang sudah rapi untuk ditampilkan di UI
    var displayName: String {
        return name.capitalized
    }
}
