//
//  DigimonRepositoryProtocol.swift
//  digi-ios
//
//  Created by Muhammad Arif on 11/04/26.
//

import Foundation

protocol PokemonRepositoryProtocol {
    func fetchPokemon(
        page: Int,
        completion: @escaping (Result<[PokemonListEntity], AppError>) -> Void
    )
    
    func fetchPokemonDetail(
        id: Int,
        completion: @escaping (Result<PokemonDetailEntity, AppError>) -> Void
    )
}
