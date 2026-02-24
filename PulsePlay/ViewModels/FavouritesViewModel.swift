//
//  FavouritesViewModel.swift
//  PulsePlay
//
//  Created by Vadlamuri Abhisusant on 24/02/26.
//

import Foundation
internal import Combine

protocol FavouritesViewModelProtocol: ObservableObject {
    var favourites: [FavouriteSong] { get set }
    
    func loadFavourites()
    func removeFavourite(id: Int)
    func mapToDTO(_ song: FavouriteSong) -> SongDTO 
    
}


class FavouritesViewModel: FavouritesViewModelProtocol {
        
        @Published var favourites: [FavouriteSong] = []
        
        private let repository: FavouriteRepositoryProtocol
        
        init(favouriteRepository: FavouriteRepositoryProtocol) {
            self.repository = favouriteRepository
            loadFavourites()
        }
        
        func loadFavourites() {
            favourites = repository.fetchFavourites()
        }
        
        func removeFavourite(id: Int) {
            repository.remove(id: id)
            loadFavourites()
        }
    
     func mapToDTO(_ song: FavouriteSong) -> SongDTO {
        SongDTO(
            trackId: Int(song.trackId),
            trackName: song.trackName,
            artistName: song.artistName,
            collectionName: song.collectionName,
            artworkUrl100: song.artworkUrl,
            previewUrl: song.previewUrl,
            releaseDate: song.releaseDate,
            primaryGenreName: song.primaryGenreName,
            trackPrice: song.trackPrice,
            currency: song.currency
        )
    }
    
}
