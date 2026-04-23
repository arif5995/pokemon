//
//  DigimonDetailViewController.swift
//  digi-ios
//
//  Created by Muhammad Arif on 11/04/26.
//

import Foundation
import UIKit

class PokemonDetailViewController: BaseViewController{
    private let viewModel: PokemonListViewModel
    private let id: Int
    
    init(viewModel: PokemonListViewModel, id: Int) {
        self.viewModel = viewModel
        self.id = id
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        embed(PokemonDetailView(pokemonId: id, viewModel: viewModel), in: view, topPadding: 0)
        bindViewModel()
    }
    
    private func bindViewModel() {
//        viewModel.fetchDetailPokemon(id: id)
    }
}
