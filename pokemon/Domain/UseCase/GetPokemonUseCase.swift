//
//  GetDigimonUseCase.swift
//  digi-ios
//
//  Created by Muhammad Arif on 11/04/26.
//

import Foundation

final class GetPokemonUseCase {
    
    private let repository: PokemonRepositoryProtocol
    
    init(repository: PokemonRepositoryProtocol) {
        self.repository = repository
    }
    
    func execute(
        page: Int,
        completion: @escaping (Result<[PokemonListEntity], AppError>) -> Void
    ) {
        repository.fetchPokemon(page: page, completion: completion)
    }
}
