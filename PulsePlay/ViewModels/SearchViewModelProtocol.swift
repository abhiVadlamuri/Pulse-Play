//
//  searchViewModelProtocol.swift
//  PulsePlay
//
//  Created by Vadlamuri Abhisusant on 24/02/26.
//

import Foundation


protocol SearchViewModelProtocol: ObservableObject {
    var songs: [SongDTO] { get }
    var recentSearches: [String] { get }
       var isLoading: Bool { get }
    var searchText: String { get set }
       var errorMessage: String? { get }
    func search(term: String) async
    func fetchNextPage() async
    func isFavourite(_ song: SongDTO) -> Bool
    func toggleFavourite(_ song: SongDTO)
    func loadFavourites()
    func onSearchTextChanged()
}
