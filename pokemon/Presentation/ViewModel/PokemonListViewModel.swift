//
//  DigimonListViewModel.swift
//  digi-ios
//
//  Created by Muhammad Arif on 11/04/26.
//

import Foundation
import Combine

class PokemonListViewModel: ObservableObject {
    
    @Published var filteredPokemons: [PokemonListEntity] = []
    @Published var allPokemons: [PokemonListEntity] = []
    @Published var pokemon: PokemonListEntity?
    @Published var pokemonDetail: PokemonDetailEntity?
    @Published var searchText: String = ""
    @Published var isLoading: Bool = false
    @Published var isLoadingDetail: Bool = false
    @Published var errorMessage: AppError?
    
    var goToPokemonDetail = PassthroughSubject<Int, Never>()
    
    // Track halaman saat ini
    private var currentPage: Int = 0
    private var isFullDataLoaded: Bool = false // Mencegah fetch jika sudah habis
    
    private var cancellables = Set<AnyCancellable>()
    private let getPokemonUseCase = GetPokemonUseCase(repository: PokemonRepository())
    private let getDetailPokemonUseCase = GetDigimonDetailUseCase(repository: PokemonRepository())
    
    init() {
            bindSearch()
            loadInitialData()
        }
    
    private func bindSearch() {
        $searchText
            .debounce(for: .milliseconds(500), scheduler: RunLoop.main)
            .removeDuplicates()
            .sink { [weak self] text in
                self?.filter(text: text)
            }
            .store(in: &cancellables)
    }
    
    private func filter(text: String) {
        if text.isEmpty {
            filteredPokemons = filteredPokemons
        } else {
            filteredPokemons = filteredPokemons.filter {
                $0.name.lowercased().contains(text.lowercased())
            }
        }
    }

    // TAMPILAN AWAL: Load page 0
    func loadInitialData() {
        guard filteredPokemons.isEmpty else { return }
        fetchPokemons(page: 0)
    }

    // UNLIMITED SCROLL: Tambah page ++1
    func loadMoreCards() {
        // Jangan load jika sedang loading, sedang mencari, atau data sudah habis
        guard !isLoading && !isFullDataLoaded && searchText.isEmpty else { return }
        
        currentPage += 1
        fetchPokemons(page: currentPage)
    }

    // REFRESHABLE: Kembali ke halaman 0
    func refreshData() {
        currentPage = 0
        isFullDataLoaded = false
        filteredPokemons = [] // Kosongkan list untuk reload
        fetchPokemons(page: 0)
    }

    private func fetchPokemons(page: Int) {
        isLoading = true
        
        getPokemonUseCase.execute(page: page) { [weak self] result in
            DispatchQueue.main.async {
                guard let self = self else { return }
                self.isLoading = false
                
                switch result {
                case .success(let data):
                    if data.isEmpty {
                        self.isFullDataLoaded = true
                    } else {
                        // Append data baru ke yang sudah ada
                        self.allPokemons.append(contentsOf: data)
                        self.filteredPokemons.append(contentsOf: data)
                    }
                    
                case .failure(let error):
                    self.errorMessage = error
                }
            }
        }
    }
    
    func fetchDetailPokemon(id: Int) {
        isLoadingDetail = true
        
        getDetailPokemonUseCase.execute(id: id) { [weak self] result in
            DispatchQueue.main.async {
                guard let self = self else { return }
                self.isLoadingDetail = false
                
                switch result {
                case .success(let data):
                    self.pokemonDetail = data
                    
                case .failure(let error):
                    self.errorMessage = error
                }
            }
        }
    }
}
