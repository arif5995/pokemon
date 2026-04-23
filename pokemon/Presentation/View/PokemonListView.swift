//
//  PokemonListView.swift
//  pokemon
//
//  Created by Muhammad Arif on 23/04/26.
//

import SwiftUI
import Kingfisher
import Combine

struct PokemonListView: View {
    @ObservedObject var viewModel: PokemonListViewModel = PokemonListViewModel()
    
    var body: some View {
        NavigationView {
            ZStack {
                List {
                    pokemonListSection
                    loadingIndicatorSection
                }
                .listStyle(.plain)
                .opacity(viewModel.filteredPokemons.isEmpty ? 0 : 1)
                                
                                if let error = viewModel.errorMessage, viewModel.filteredPokemons.isEmpty {
                                    ErrorStateView(error: error) {
                                        viewModel.refreshData()
                                    }
                                }
                                
                                if viewModel.isLoading && viewModel.filteredPokemons.isEmpty {
                                    ProgressView("Memuat Pokemon...")
                                }
            }
            .padding(.top, -10)
            .navigationTitle("Pokemon")
            .navigationBarTitleDisplayMode(.inline)
            .searchable(text: $viewModel.searchText, prompt: "Search Pokemon...")
            .onChange(of: viewModel.searchText) { _, newValue in
                if newValue.isEmpty {
                    viewModel.refreshData()
                }
            }
            .refreshable {
                viewModel.refreshData()
            }
        }
        .onAppear {
            if viewModel.filteredPokemons.isEmpty && !viewModel.isLoading {
                viewModel.loadMoreCards()
            }
        }
        .alert(item: $viewModel.errorMessage) { error in
            Alert(title: Text("Error"), message: Text(error.localizedDescription))
        }
    }
    
    // Sub-view untuk daftar Pokemon
    private var pokemonListSection: some View {
        ForEach(viewModel.filteredPokemons) { data in
            PokemonRowView(pokemon: data)
                .onTapGesture {
                    viewModel.goToPokemonDetail.send(Int(data.id) ?? 0)
                }
                .onAppear {
                    if data == viewModel.filteredPokemons.last {
                        viewModel.loadMoreCards()
                    }
                }
                .listRowSeparator(.hidden)
                .listRowBackground(Color.clear)
                .listRowInsets(EdgeInsets(top: 4, leading: 2, bottom: 4, trailing: 2))
        }
    }
    
    // Sub-view untuk loading di bawah
    private var loadingIndicatorSection: some View {
        Group {
            if viewModel.isLoading && !viewModel.filteredPokemons.isEmpty {
                HStack {
                    Spacer()
                    ProgressView()
                    Spacer()
                }
                .listRowSeparator(.hidden)
                .listRowBackground(Color.clear)
            }
        }
    }
}
