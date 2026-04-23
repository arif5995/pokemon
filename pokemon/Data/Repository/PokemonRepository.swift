//
//  PokemonRepository.swift
//  pokemon
//
//  Created by Muhammad Arif on 11/04/26.
//

import Foundation

final class PokemonRepository: PokemonRepositoryProtocol {
    func fetchPokemonDetail(id: Int, completion: @escaping (Result<PokemonDetailEntity, AppError>) -> Void) {
        api.request(endpoint: .detailPokemon(id: id)) { [weak self] (result: Result<PokemonDetailResponse, NetworkError>) in
            
            guard let self = self else { return }
            
            switch result {
                
            case .success(let response):
                let mapped = response.toEntity
                
                completion(.success(mapped))
                
            case .failure(let error):
                completion(.failure(self.mapError(error)))
            }
        }
    }
    
    
    private let api = APIClient.shared
    
    func fetchPokemon(
        page: Int,
        completion: @escaping (Result<[PokemonListEntity], AppError>) -> Void) {
        api.request(endpoint: .pokemonList(page: page)) { [weak self] (result: Result<PokemonListResponse, NetworkError>) in
            
            guard let self = self else { return }
            
            switch result {
                
            case .success(let response):
                let mapped = response.results
                    .map { $0.mapToEntity }
                
                completion(.success(mapped))
                
            case .failure(let error):
                completion(.failure(self.mapError(error)))
            }
        }
    }

    

    
    private func mapError(_ error: NetworkError) -> AppError {
        // Jika NetworkError Anda sudah memiliki case yang detail:
        switch error {
        case .noInternet:
            return .noInternet // Menggunakan case dari AppError yang kita buat sebelumnya
            
        case .serverError(let message):
            return .apiError(message: message)
            
        default:
            return .unknown
        }
    }
    

}
