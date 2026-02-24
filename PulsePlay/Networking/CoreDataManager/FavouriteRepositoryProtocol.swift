//
//  FavouriteRepositoryProtocol.swift
//  PulsePlay
//
//  Created by Vadlamuri Abhisusant on 24/02/26.
//

import Foundation

protocol FavouriteRepositoryProtocol {
    func fetchFavourites() -> [FavouriteSong]
    func add(song: SongDTO)
    func remove(id: Int)
}
