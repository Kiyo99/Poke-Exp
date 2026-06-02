//
//  PokemonStore.swift
//  uikit_swiftui_crashapp
//
//  Created by Godsfavour Ngo Kio on 2026-06-01.
//
import Foundation

class PokemonStore {
    
    private let fileURL: URL = {
        let documents = FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask)[0]
        return documents.appendingPathComponent("pokemons.json")
    }()
    
    func save(_ pokemon: [Pokemon]) throws {
        let data = try JSONEncoder().encode(pokemon)
        try data.write(to: fileURL, options: .atomic)
    }
    
    func load() throws -> [Pokemon] {
        guard FileManager.default.fileExists(atPath: fileURL.path) else { return [] }
        let data = try Data(contentsOf: fileURL)
        return try JSONDecoder().decode([Pokemon].self, from: data)
    }
    
    func size() -> Int {
        let attributes = try? FileManager.default.attributesOfItem(atPath: fileURL.path)
        return attributes?[.size] as? Int ?? 0
    }
}
