//
//  ContentView.swift
//  PokeAPI
//
//  Created by Luis Humberto Martinez Echegaray on 09/01/25.
//

import SwiftUI

struct ContentView: View {
    @ObservedObject var homePresenter: HomePresenter
        
    var body: some View {
            NavigationSplitView {
                List {
                    if let results = homePresenter.listPokemons?.results {
                        ForEach(results, id: \.id) { poke in
                            NavigationLink {
                                homePresenter.tapInfoPokemon(url: poke.url)
                            } label: {
                                Text("\(poke.name)")
                            }
                        }
                    } else {
                        Text("Cargando pokemones...")
                    }
                }
                .navigationTitle("Lista Pokemons")
            } detail: {
                Text("Selecciona un Pokémon")
            }
        .onAppear() {
            homePresenter.onViewAppear()
        }
    }
}

#Preview {
    ContentView(homePresenter: HomePresenter(homeInteractor: HomeInteractor(), router: HomeRouter()))
}
