//
//  ListPokemonsModel.swift
//  PokeAPI
//
//  Created by Luis Humberto Martinez Echegaray on 09/01/25.
//

import Foundation

struct ListPokemonsModel: Codable, Identifiable {
    var id = UUID()
    
    var next: String?
    var previous: String?
    var results: [NamesPokemon]
    
    private enum CodingKeys: String, CodingKey {
        case next, previous, results
    }
}


let listaPokemones = ListPokemonsModel(
    next: "https://pokeapi.co/api/v2/pokemon?offset=20&limit=20",
    previous: nil,
    results: [
        NamesPokemon(name: "bulbasaur", url: "https://pokeapi.co/api/v2/pokemon/1/"),
        NamesPokemon(name: "ivysaur", url: "https://pokeapi.co/api/v2/pokemon/2/"),
        NamesPokemon(name: "venusaur", url: "https://pokeapi.co/api/v2/pokemon/3/"),
        NamesPokemon(name: "bulbasaur", url: "https://pokeapi.co/api/v2/pokemon/1/"),
        NamesPokemon(name: "ivysaur", url: "https://pokeapi.co/api/v2/pokemon/2/"),
        NamesPokemon(name: "venusaur", url: "https://pokeapi.co/api/v2/pokemon/3/"),
        NamesPokemon(name: "bulbasaur", url: "https://pokeapi.co/api/v2/pokemon/1/"),
        NamesPokemon(name: "ivysaur", url: "https://pokeapi.co/api/v2/pokemon/2/"),
        NamesPokemon(name: "venusaur", url: "https://pokeapi.co/api/v2/pokemon/3/"),
        NamesPokemon(name: "bulbasaur", url: "https://pokeapi.co/api/v2/pokemon/1/"),
        NamesPokemon(name: "ivysaur", url: "https://pokeapi.co/api/v2/pokemon/2/"),
        NamesPokemon(name: "venusaur", url: "https://pokeapi.co/api/v2/pokemon/3/"),
        NamesPokemon(name: "bulbasaur", url: "https://pokeapi.co/api/v2/pokemon/1/"),
        NamesPokemon(name: "ivysaur", url: "https://pokeapi.co/api/v2/pokemon/2/"),
        NamesPokemon(name: "venusaur", url: "https://pokeapi.co/api/v2/pokemon/3/"),
        NamesPokemon(name: "bulbasaur", url: "https://pokeapi.co/api/v2/pokemon/1/"),
        NamesPokemon(name: "ivysaur", url: "https://pokeapi.co/api/v2/pokemon/2/"),
        NamesPokemon(name: "venusaur", url: "https://pokeapi.co/api/v2/pokemon/3/"),
        
    ]
)
