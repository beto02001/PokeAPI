//
//  HomeRouter.swift
//  PokeAPI
//
//  Created by Luis Humberto Martinez Echegaray on 10/01/25.
//

import Foundation
import SwiftUI

class HomeRouter {
    
    var infoRouter: InfoRouter?
    
    func create() -> ContentView {
        self.infoRouter = InfoRouter()
        let interactor = HomeInteractor()
        let presenter = HomePresenter(homeInteractor: interactor, router: self)
        return ContentView(homePresenter: presenter)
    }
    
    func goToModuleInfo(url: String) -> InfoPokemonUIView {
        guard let router = infoRouter else { return InfoPokemonUIView(infoPresenter: InfoPresenter(infoInteractor: InfoInteractor(), url: "")) }
        return router.showInfo(url: url)
        
    }
}
