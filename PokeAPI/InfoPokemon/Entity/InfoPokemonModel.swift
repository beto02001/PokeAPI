//
//  InfoPokemonModel.swift
//  PokeAPI
//
//  Created by Luis Humberto Martinez Echegaray on 10/01/25.
//

import Foundation

struct InfoPokemonModel: Codable, Identifiable {
    var id = UUID()
    var name: String
    var weight: Int
    var abilities: [Ability]
    var images: Sprites
    
    enum CodingKeys: String, CodingKey {
        case name, weight, abilities, images = "sprites"
    }
    
    init(id: UUID = UUID(), name: String, weight: Int, abilities: [Ability]) {
        self.id = id
        self.name = name
        self.weight = weight
        self.abilities = abilities
        self.images = Sprites(image: "")
    }
    
    init() {
        self.name = "name"
        self.weight = 0
        self.abilities = [.init(ability: .init(name: "Prueba habilidad"))]
        self.images = Sprites(image: "")
    }
}

struct Ability: Codable, Identifiable {
    var id = UUID()
    var ability: InfoAbility
    
    enum CodingKeys: String, CodingKey {
        case ability
    }
}

struct InfoAbility: Codable {
    var name: String
}

struct Sprites: Codable {
    var image: String
    
    enum CodingKeys: String, CodingKey {
        case image = "front_default"
    }
}

let infoPokemonsHardcode: [InfoPokemonModel] = [
    InfoPokemonModel(
        name: "bulbasaur",
        weight: 69,
        abilities: [
            .init(ability: InfoAbility(name: "overgrow")),
            .init(ability: InfoAbility(name: "chlorophyll")),
        ]
    ),
    InfoPokemonModel(
        name: "ivysaur",
        weight: 130,
        abilities: [
            .init(ability: InfoAbility(name: "overgrow")),
            .init(ability: InfoAbility(name: "chlorophyll")),
        ]
    ),
    InfoPokemonModel(
        name: "venusaur",
        weight: 1000,
        abilities: [
            .init(ability: InfoAbility(name: "overgrow")),
            .init(ability: InfoAbility(name: "chlorophyll")),
        ]
    ),
    InfoPokemonModel(
        name: "bulbasaur",
        weight: 69,
        abilities: [
            .init(ability: InfoAbility(name: "overgrow")),
            .init(ability: InfoAbility(name: "chlorophyll")),
        ]
    ),
    InfoPokemonModel(
        name: "ivysaur",
        weight: 130,
        abilities: [
            .init(ability: InfoAbility(name: "overgrow")),
            .init(ability: InfoAbility(name: "chlorophyll")),
        ]
    ),
    InfoPokemonModel(
        name: "venusaur",
        weight: 1000,
        abilities: [
            .init(ability: InfoAbility(name: "overgrow")),
            .init(ability: InfoAbility(name: "chlorophyll")),
        ]
    ),
    InfoPokemonModel(
        name: "bulbasaur",
        weight: 69,
        abilities: [
            .init(ability: InfoAbility(name: "overgrow")),
            .init(ability: InfoAbility(name: "chlorophyll")),
        ]
    ),
    InfoPokemonModel(
        name: "ivysaur",
        weight: 130,
        abilities: [
            .init(ability: InfoAbility(name: "overgrow")),
            .init(ability: InfoAbility(name: "chlorophyll")),
        ]
    ),
    InfoPokemonModel(
        name: "venusaur",
        weight: 1000,
        abilities: [
            .init(ability: InfoAbility(name: "overgrow")),
            .init(ability: InfoAbility(name: "chlorophyll")),
        ]
    ),
]
