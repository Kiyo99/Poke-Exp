//
//  PokemonListScreen.swift
//  uikit_swiftui_crashapp
//
//  Created by Godsfavour Ngo Kio on 2026-06-01.
//

import SwiftUI

struct PokemonListScreen: View {
    @State var viewModel = PokemonViewModel()
    var onSelectPokemon: (Pokemon) -> Void
    
    var body: some View {
        List(viewModel.pokemon) { pokemon in
            Button(action: {
                onSelectPokemon(pokemon)
            }){
                HStack {
                    AsyncImage(url: pokemon.imageURL) { image in
                        image
                            .resizable()
                            .frame(width: 50, height: 50)
                    } placeholder: {
                        ProgressView()
                            .frame(width: 50, height: 50)
                    }
                    Text(pokemon.name.capitalized)
                        .font(.headline)
                }
            }
            .buttonStyle(.plain)
            .onAppear {
                if pokemon.id == viewModel.pokemon.last?.id {
                    viewModel.loadNextPage()
                }
            }
        }
        .navigationTitle("Pokémon")
        .overlay {
            if viewModel.isLoading {
                ProgressView("Loading...")
            }
        }
        .onAppear {
            viewModel.loadPokemon()
        }
    }
}
