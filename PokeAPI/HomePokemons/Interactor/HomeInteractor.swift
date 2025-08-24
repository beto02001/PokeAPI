//
//  HomeInteractor.swift
//  PokeAPI
//
//  Created by Luis Humberto Martinez Echegaray on 10/01/25.
//

import Foundation
import Combine
import UIKit

class HomeInteractor {
    enum ErrorPokemon: Error {
        case errorServer
    }
    
    private var cancellable: AnyCancellable?
    
    func getListPokemons() -> Future<ListPokemonsModel, ErrorPokemon> {
        print("Cargando...")
        return Future { promesa in
            let url = URL(string: "https://pokeapi.co/api/v2/pokemon?offset=0&limit=100")!

            self.cancellable = URLSession.shared.dataTaskPublisher(for: url)
                .map(\.data)
                .decode(type: ListPokemonsModel.self, decoder: JSONDecoder())
                .delay(for: .seconds(2), scheduler: DispatchQueue.main)
                .sink { completion in
                    switch completion {
                    case .failure(let error):
                        print("Error: ", error.localizedDescription)
                        promesa(.failure(.errorServer))
                    case .finished:
                        print("Completado")
                    }
                } receiveValue: { listPokemon in
                    print("Pokemons obtenidos: ", listPokemon)
                    promesa(.success(listPokemon))
                }
        }
    }
}
