//
//  PokeAPIApp.swift
//  PokeAPI
//
//  Created by Luis Humberto Martinez Echegaray on 09/01/25.
//

import SwiftUI

@main
struct PokeAPIApp: App {
    var body: some Scene {
        WindowGroup {
            HomeRouter().create()
        }
    }
}
