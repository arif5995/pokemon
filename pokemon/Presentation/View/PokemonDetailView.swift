//
//  DigimonDetailView.swift
//  digi-ios
//
//  Created by Muhammad Arif on 11/04/26.
//

import SwiftUI
import Kingfisher

struct PokemonDetailView: View {
    let pokemonId: Int
    @ObservedObject var viewModel: PokemonListViewModel = PokemonListViewModel()
    
    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                // Header Gambar
                headerView
                
                VStack(alignment: .leading, spacing: 20) {
                    
                    
                    // Stats Section
                    if let detail = viewModel.pokemonDetail {
                        // Nama & Types
                        titleSection(detail: detail)
                        
                        infoSection(detail: detail)
                        
                        // Menampilkan Evolusi jika ada (Requirement Hanabank)
                        evolutionSection(evolvesFrom: detail.evolvesFrom)
                        
                        statsSection(stats: detail.stats)
                    } else if viewModel.isLoading {
                        ProgressView().frame(maxWidth: .infinity).padding()
                    }
                }
                .padding(25)
                .background(Color(UIColor.systemBackground))
                .cornerRadius(30)
                .offset(y: -30)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            viewModel.fetchDetailPokemon(id: pokemonId)
        }
    }
    
    // MARK: - Subviews
    private var headerView: some View {
        ZStack {
            LinearGradient(gradient: Gradient(colors: [Color.blue.opacity(0.3), Color.blue.opacity(0.1)]), startPoint: .top, endPoint: .bottom)
            
            KFImage(URL(string: viewModel.pokemonDetail?.imageUrl ?? ""))
                .resizable()
                .scaledToFit()
                .frame(width: 220, height: 220)
                .padding(.top, 50)
                .padding(.bottom, 60)
        }
    }
    
    private func titleSection(detail: PokemonDetailEntity) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(detail.displayName)
                    .font(.system(size: 35, weight: .bold, design: .rounded))
                
                Spacer()
                
                // Langsung panggil properti dari entity
                Text(detail.formattedId)
                    .font(.title2)
                    .foregroundColor(.secondary)
            }
            
            HStack {
                // Gunakan data langsung dari parameter 'detail' agar konsisten
                ForEach(detail.types, id: \.self) { type in
                    Text(type)
                        .padding(.horizontal, 15)
                        .padding(.vertical, 6)
                        .background(Color.blue.opacity(0.8))
                        .foregroundColor(.white)
                        .clipShape(Capsule())
                }
            }
        }
    }
    
    private func infoSection(detail: PokemonDetailEntity) -> some View {
        HStack {
            VStack {
                Text(detail.weight).bold() // Langsung ambil string dari Entity
                Text("Weight").font(.caption).foregroundColor(.secondary)
            }.frame(maxWidth: .infinity)
            
            VStack {
                Text(detail.height).bold() // Langsung ambil string dari Entity
                Text("Height").font(.caption).foregroundColor(.secondary)
            }.frame(maxWidth: .infinity)
        }
        .padding()
        .background(Color.gray.opacity(0.05))
        .cornerRadius(15)
    }

    private func evolutionSection(evolvesFrom: String?) -> some View {
        VStack(alignment: .leading, spacing: 5) {
            Text("Evolves From").font(.headline)
            Text(evolvesFrom ?? "Base Form")
                .font(.subheadline)
                .foregroundColor(evolvesFrom == nil ? .secondary : .primary)
        }
    }

    private func statsSection(stats: [PokemonStatEntity]) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Base Stats").font(.headline)
            ForEach(stats) { stat in
                HStack {
                    Text(stat.shortName) // Gunakan singkatan (HP, ATK, dll)
                        .font(.caption)
                        .frame(width: 50, alignment: .leading)
                    
                    Text("\(stat.value)")
                        .font(.caption)
                        .bold()
                        .frame(width: 30)
                    
                    ProgressView(value: stat.progressValue, total: 1.0)
                        .tint(stat.value > 70 ? .green : .orange)
                }
            }
        }
    }
}
