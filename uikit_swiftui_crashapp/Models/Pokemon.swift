//
//  Pokemon.swift
//  uikit_swiftui_crashapp
//
//  Created by Godsfavour Ngo Kio on 2026-06-01.
//
import Foundation

struct PokemonListResponse: Codable {
    let results: [PokemonListItem]
}

struct PokemonListItem: Codable {
    let name: String
}

struct PokemonDetailResponse: Codable {
    let id: Int
    let name: String
    let sprites: Sprites
}

struct Sprites: Codable {
    let front_default: String?
}

struct Pokemon: Identifiable, Codable {
    let id: Int
    let name: String
    let imageURL: URL?
}
