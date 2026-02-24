//
//  FavouritesRepository.swift
//  PulsePlay
//
//  Created by Vadlamuri Abhisusant on 24/02/26.
//

import Foundation
import CoreData

final class CoreDataFavouriteRepository: FavouriteRepositoryProtocol {
    
    private let context: NSManagedObjectContext
    
    init(context: NSManagedObjectContext) {
        self.context = context
    }
    
    func fetchFavourites() -> [FavouriteSong] {
        let request: NSFetchRequest<FavouriteSong> = FavouriteSong.fetchRequest()
        
        let results = (try? context.fetch(request)) ?? []
        return results
    }
    
    func add(song: SongDTO) {
        let entity = FavouriteSong(context: context)
        entity.trackId = Int64(song.trackId)
        entity.trackName = song.trackName
        entity.artistName = song.artistName
        entity.collectionName = song.collectionName
        entity.artworkUrl = song.artworkUrl100
        entity.previewUrl = song.previewUrl
        entity.releaseDate = song.releaseDate
        entity.primaryGenreName = song.primaryGenreName
        entity.trackPrice = song.trackPrice ?? 0
        entity.currency = song.currency
        
        try? context.save()
    }
    
    func remove(id: Int) {
        let request: NSFetchRequest<FavouriteSong> = FavouriteSong.fetchRequest()
        request.predicate = NSPredicate(format: "trackId == %d", id)
        
        if let result = try? context.fetch(request).first {
            context.delete(result)
            try? context.save()
        }
    }
}
