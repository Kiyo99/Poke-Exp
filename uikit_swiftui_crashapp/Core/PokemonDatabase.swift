//
//  PokemonDatabase.swift
//  uikit_swiftui_crashapp
//
//  Created by Godsfavour Ngo Kio on 2026-06-02.
//

import Foundation
import SQLite3

class PokemonDatabase {
    private var db: OpaquePointer?
    private let SQLITE_TRANSCIENT = unsafeBitCast(-1, to: sqlite3_destructor_type.self)
    
    init() {
        guard let url = FileManager.default
            .urls(for: .cachesDirectory, in: .userDomainMask)
            .first?
            .appending(path: "pokemon.sqlite") else { return }
        sqlite3_open(url.path(percentEncoded: false), &db)
        createTable()
    }
    
    private func createTable() {
        let sql = """
            CREATE TABLE IF NOT EXISTS pokemon (
                id INTEGER PRIMARY KEY,
                name TEXT NOT NULL,
            imageURL TEXT
            );
            """
        
        sqlite3_exec(db, sql, nil, nil, nil)
        print("pokemon table created or already exists")
    }
    
    func insert(_ pokemon: Pokemon){
        let sql = "INSERT OR REPLACE INTO pokemon (id, name, imageURL) VALUES (?, ?, ?);"
        var statement: OpaquePointer?
        sqlite3_prepare_v2(db, sql, -1, &statement, nil)
        sqlite3_bind_int(statement, 1, Int32(pokemon.id))
        sqlite3_bind_text(statement, 2, pokemon.name, -1, SQLITE_TRANSCIENT)
        sqlite3_bind_text(statement, 3, pokemon.imageURL?.absoluteString ?? "", -1, SQLITE_TRANSCIENT)
        sqlite3_step(statement)
        sqlite3_finalize(statement)
    }
    
    func fetchPage(limit: Int, offset: Int) -> [Pokemon]{
        let sql = "SELECT id, name, imageURL FROM pokemon LIMIT ? OFFSET ?;"
        var statement: OpaquePointer?
        var results: [Pokemon] = []
        
        sqlite3_prepare_v2(db, sql, -1, &statement, nil)
        sqlite3_bind_int(statement, 1, Int32(limit))
        sqlite3_bind_int(statement, 2, Int32(offset))
        
        while sqlite3_step(statement) == SQLITE_ROW {
            let id = Int(sqlite3_column_int(statement, 0))
            let name = String(cString: sqlite3_column_text(statement, 1))
            let urlString = String(cString: sqlite3_column_text(statement, 2))
            results.append(Pokemon(id: id, name: name, imageURL: URL(string: urlString)))
        }
        
        sqlite3_finalize(statement)
        return results
    }
    
    deinit {
        sqlite3_close(db)
        print("De-initialized PokemonDatabase")
    }
}
