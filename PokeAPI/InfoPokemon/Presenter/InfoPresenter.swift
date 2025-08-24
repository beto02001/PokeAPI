//
//  InfoPresenter.swift
//  PokeAPI
//
//  Created by Luis Humberto Martinez Echegaray on 10/01/25.
//

import Foundation
import Combine

protocol InfoPresenterProtocol: ObservableObject, AnyObject {
    var infoInteractor: InfoInteractor { get }
    func onViewAppear(url: String)
}


class InfoPresenter: InfoPresenterProtocol {
    
    internal let infoInteractor: InfoInteractor
    private var cancellables = Set<AnyCancellable>()
    var url: String
    
    @Published var infoPokemons: InfoPokemonModel?
    
    init(infoInteractor: InfoInteractor, url: String) {
        self.url = url
        self.infoInteractor = infoInteractor
    }
    
    init(infoInteractor: InfoInteractor = InfoInteractor()) {
        self.infoInteractor = infoInteractor
        self.url = ""
    }
    
    func onViewAppear(url: String) {
        infoInteractor.getInfoPokemon(urlString: url).sink { completion in
            print("Completion")
        } receiveValue: { info in
            DispatchQueue.main.async {
                self.infoPokemons = info
            }
        }.store(in: &cancellables)
    }
}

class InfoPresenterMock: InfoPresenterProtocol {
    
    var infoInteractor: InfoInteractor
    
    init(infoInteractor: InfoInteractor = InfoInteractor()) {
        self.infoInteractor = infoInteractor
    }
    
    func onViewAppear(url: String) {
        
    }
}
