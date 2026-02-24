//
//  songDTO.swift
//  PulsePlay
//
//  Created by Vadlamuri Abhisusant on 24/02/26.
//

import Foundation


struct SearchResponse: Codable {
    let resultCount: Int
    let results: [SongDTO]
}

// MARK: - Song DTO (Only Required Fields)

struct SongDTO: Codable, Identifiable {
    
    // Unique Identifier
    let trackId: Int
    
    // List Screen
    let trackName: String?
    let artistName: String?
    let collectionName: String?
    let artworkUrl100: String?
    
    // Detail Screen
    let previewUrl: String?
    let releaseDate: String?
    let primaryGenreName: String?
    let trackPrice: Double?
    let currency: String?
    
    var id: Int { trackId }
}
