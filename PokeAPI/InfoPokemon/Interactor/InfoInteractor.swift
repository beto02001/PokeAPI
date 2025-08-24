//
//  InfoInteractor.swift
//  PokeAPI
//
//  Created by Luis Humberto Martinez Echegaray on 10/01/25.
//

import Foundation
import Combine

class InfoInteractor {
    
    private var cancellable: AnyCancellable?
    
    enum ErrorInfoPokemon: Error {
        case errorGetInfo
    }
    
    func getInfoPokemon(urlString: String) -> Future<InfoPokemonModel, ErrorInfoPokemon> {
        let url = URL(string: urlString)!
        return Future { promesa in
            self.cancellable = URLSession.shared.dataTaskPublisher(for: url)
                .map(\.data)
                .decode(type: InfoPokemonModel.self, decoder: JSONDecoder())
                .delay(for: .seconds(2), scheduler: DispatchQueue.main)
                .sink(receiveCompletion: { completion in
                    print("Completado ", completion)
                }, receiveValue: { infoPoke in
                    print("Info: ", infoPoke)
                    promesa(.success(infoPoke))
                })
        }
    }
}
