//
//  PokemonViewModel.swift
//  uikit_swiftui_crashapp
//
//  Created by Godsfavour Ngo Kio on 2026-06-01.
//

import Foundation

@Observable
@MainActor
class PokemonViewModel {
    var pokemon: [Pokemon] = []
    var isLoading = false
    
    private let service = NetworkService()
    private let cache = ImageCache()
//    private let store = PokemonStore()
    private let database = PokemonDatabase()
    
    private var currentOffset = 0
    private var pageSize = 20
    
    func loadPokemon(){
        guard pokemon.isEmpty else { return }
        Task {
            let cachedPokemon = database.fetchPage(limit: pageSize, offset: currentOffset)
            if !cachedPokemon.isEmpty {
                print("Found \(cachedPokemon.count) cached pokemon in our sql db on load with the first item being: \(cachedPokemon.first?.name ?? "")")
                pokemon = cachedPokemon
                currentOffset = cachedPokemon.count
                return
            }
            
            print("There were no cached items when loading, fetching from the network now")
            await fetchFromNetwork()
        }
    }
    
    func loadNextPage(){
        guard !isLoading else { return }
        print("Last element appeared, load new data")
        isLoading = true
        Task {
            defer { isLoading = false }
            let cachedPokemon = database.fetchPage(limit: pageSize, offset: currentOffset)
            if !cachedPokemon.isEmpty {
                print("We got some data from the SQL DB before hitting the network, with offset: \(currentOffset)")
                pokemon.append(contentsOf: cachedPokemon)
                currentOffset += pageSize
                return
            }
            
            print("There were no extra items with the offset, fetching from the network now")
            await fetchFromNetwork()
        }
    }
    
    func fetchFromNetwork() async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            let names = try await service.fetchPokemonList(limit: pageSize, offset: currentOffset)
            let results = try await withThrowingTaskGroup(of: Pokemon.self) { group in
                for name in names {
                    group.addTask { try await self.service.fetchPokemon(named: name)}
                }
                
                var collected: [Pokemon] = []
                for try await pokemon in group { collected.append(pokemon) }
                return collected
            }
            
            pokemon.append(contentsOf: results)
            results.forEach { database.insert($0) }
            currentOffset += pageSize
        } catch {
            print(error.localizedDescription)
        }
    }
}
