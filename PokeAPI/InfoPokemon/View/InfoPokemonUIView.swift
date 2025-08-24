//
//  InfoPokemonUIView.swift
//  PokeAPI
//
//  Created by Luis Humberto Martinez Echegaray on 10/01/25.
//

import SwiftUI

struct InfoPokemonUIView: View {
    @ObservedObject var infoPresenter: InfoPresenterMock = InfoPresenterMock()
    
    var body: some View {
        VStack {
            Spacer()
            //let info = infoPresenter.infoPokemons ?? InfoPokemonModel()
            let info = infoPokemonsHardcode[0]
            Text("Nombre Pokemon: \(info.name)")
                .font(.title)
                .bold()
            Text("Peso: \(info.weight)")
            List(info.abilities) { ability in
                Text("\(ability.ability.name)")
            }.navigationTitle(info.name)
        }
        .onAppear() {
            infoPresenter.onViewAppear(url: "")
        }
    }
}

#Preview {
    //InfoPokemonUIView(infoPresenter: InfoPresenter(infoInteractor: InfoInteractor(), url: ""))
    InfoPokemonUIView(infoPresenter: InfoPresenterMock())
}
