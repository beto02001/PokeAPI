//
//  NamesPokemon.swift
//  PokeAPI
//
//  Created by Luis Humberto Martinez Echegaray on 09/01/25.
//

import Foundation

struct NamesPokemon: Codable, Identifiable {
    var id = UUID()
    
    var name: String
    var url: String
    
    private enum CodingKeys: String, CodingKey {
        case name, url
    }
}

