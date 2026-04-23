//
//  DigimonRawView.swift
//  digi-ios
//
//  Created by Muhammad Arif on 11/04/26.
//

import SwiftUI
import Kingfisher

struct PokemonRowView: View {
    let pokemon: PokemonListEntity
    
    var body: some View {
        HStack(spacing: 16) {
            // Gambar dengan Background kotak tumpul
            KFImage(URL(string: pokemon.imageUrl))
                .resizable()
                .placeholder { ProgressView() }
                .scaledToFit()
                .frame(width: 50, height: 50)
                .padding(10)
                .background(Color.gray.opacity(0.1))
                .cornerRadius(15)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(pokemon.displayName)
                    .font(.system(size: 18, weight: .bold, design: .rounded))
                
                Text("#" + String(format: "%03d", Int(pokemon.id) ?? 0))
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color(UIColor.systemBackground))
                .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 4)
        )
        // Beri sedikit margin agar kartu tidak menempel satu sama lain
        .padding(.horizontal, 4)
        .padding(.vertical, 4)
    }
}
