//
//  GetDigimonDetailUseCase.swift
//  digi-ios
//
//  Created by Muhammad Arif on 11/04/26.
//

import Foundation

final class GetDigimonDetailUseCase {
    private let repository: PokemonRepositoryProtocol
    
    init(repository: PokemonRepositoryProtocol) {
        self.repository = repository
    }
    
    func execute(id: Int, completion: @escaping (Result<PokemonDetailEntity, AppError>) -> Void) {
        repository.fetchPokemonDetail(id: id, completion: completion)
    }
}
