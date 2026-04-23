//
//  DigimonListViewController.swift
//  digi-ios
//
//  Created by Muhammad Arif on 11/04/26.
//

import Foundation
import UIKit
import Combine

class PokemonListViewController: BaseViewController{
    private let viewModel: PokemonListViewModel = PokemonListViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        embed(PokemonListView(viewModel: viewModel), in: view, topPadding: 0)
        bindViewModel()
    }
    
    private func bindViewModel() {
        viewModel.loadInitialData()
        
        viewModel.goToPokemonDetail
            .sink { [weak self] id in
                guard let self = self else { return }
                let vc = PokemonDetailViewController(viewModel: viewModel, id: id)
                self.navigationController?.pushViewController(vc, animated: true)
            }
            .store(in: &cancellables)
    }
}



