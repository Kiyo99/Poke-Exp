//
//  NetworkService.swift
//  uikit_swiftui_crashapp
//
//  Created by Godsfavour Ngo Kio on 2026-06-01.
//
import Foundation

class NetworkService {
    func fetchPokemonList(limit: Int, offset: Int = 0) async throws -> [String] {
        let url = URL(string: "https://pokeapi.co/api/v2/pokemon?limit=\(limit)&offset=\(offset)")!
        let (data, _) = try await URLSession.shared.data(from: url)
        
        // decode and return array of names
        do {
            let names = try JSONDecoder().decode(PokemonListResponse.self, from: data)
            return names.results.map{ $0.name }
        } catch {
            print(error)
            throw URLError(.cannotDecodeContentData)
        }
        
    }

    func fetchPokemon(named name: String) async throws -> Pokemon {
        let url = URL(string: "https://pokeapi.co/api/v2/pokemon/\(name)")!
        let (data, _) = try await URLSession.shared.data(from: url)
        
        // decode and return array of pokemon
        do {
            let pokemon = try JSONDecoder().decode(PokemonDetailResponse.self, from: data)
            return Pokemon (
                id: pokemon.id,
                name: pokemon.name,
                imageURL: URL(string: pokemon.sprites.front_default ?? "")
            )
        } catch {
            print(error)
            throw URLError(.cannotDecodeContentData)
        }
    }
}
