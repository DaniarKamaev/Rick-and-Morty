//
//  ModelAPI.swift
//  tect
//
//  Created by а on 23.12.2025.
//

import Foundation

public struct CharacterResponse: Codable {
    let info: Info
    let results: [Character]
}

public struct Character: Codable {
    let id: Int
    let name: String
    let status: String
    let species: String
    let type: String
    let gender: String
    let origin: Origin
    let location: Location
    let image: String
    let episode: [String]
    let url: String
    let created: String
}

public struct Origin: Codable {
    let name: String
    let url: String
}

public struct Location: Codable {
    let name: String
    let url: String
}

public struct Info: Codable {
    let count: Int
    let pages: Int
    let next: String?
    let prev: String?
}
