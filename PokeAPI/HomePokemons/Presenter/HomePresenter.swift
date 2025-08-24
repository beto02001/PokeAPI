//
//  HomePresenter.swift
//  PokeAPI
//
//  Created by Luis Humberto Martinez Echegaray on 10/01/25.
//

import Foundation
import Combine

class HomePresenter: ObservableObject {
    
    private let homeInteractor: HomeInteractor
    private var cancellables = Set<AnyCancellable>()
    private var router: HomeRouter
    
    @Published var listPokemons: ListPokemonsModel?
    
    init(homeInteractor: HomeInteractor, router: HomeRouter) {
        self.homeInteractor = homeInteractor
        self.router = router
    }
    
    func onViewAppear() {
        homeInteractor.getListPokemons().sink { completion in
            print("Completion")
        } receiveValue: { [weak self] list in
            DispatchQueue.main.async {
                self?.listPokemons = list
            }
        }.store(in: &cancellables)
    }
    
    func tapInfoPokemon(url: String) -> InfoPokemonUIView {
        return router.goToModuleInfo(url: url)
    }
}

