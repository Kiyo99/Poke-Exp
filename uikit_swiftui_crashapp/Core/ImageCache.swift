//
//  ImageCache.swift
//  uikit_swiftui_crashapp
//
//  Created by Godsfavour Ngo Kio on 2026-06-01.
//
import Foundation

actor ImageCache {
    private var cache: [URL: Data] = [:]
    
    func image(for url: URL) -> Data? {
        return cache[url]
    }
    
    func store(_ data: Data, for url: URL){
        cache[url] = data
    }
    
    func loadImage(from url: URL) async throws -> Data {
        if let cached = cache[url]{
            return cached
        }
        let (data, _) = try await URLSession.shared.data(from: url)
        cache[url] = data
        return data
    }
}
