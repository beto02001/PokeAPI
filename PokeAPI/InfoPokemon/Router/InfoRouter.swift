//
//  InfoRouter.swift
//  PokeAPI
//
//  Created by Luis Humberto Martinez Echegaray on 10/01/25.
//

import Foundation
import SwiftUI

class InfoRouter {
    func showInfo(url: String) -> InfoPokemonUIView {
        let interactor = InfoInteractor()
        let presenter = InfoPresenter(infoInteractor: interactor, url: url)
        return InfoPokemonUIView(infoPresenter: presenter)
    }
}
