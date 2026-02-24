//
//  searchViewModel.swift
//  PulsePlay
//
//  Created by Vadlamuri Abhisusant on 24/02/26.
//

import Foundation
internal import Combine

final class SearchViewModel: SearchViewModelProtocol {

    @Published var songs: [SongDTO] = []
    @Published private(set) var recentSearches: [String] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var searchText: String = ""
    @Published private(set) var favouriteIDs: Set<Int> = []
    private var searchTask: Task<Void, Never>?
    
    private let apiClass: ApiRequestProtocol
    private let recentKey = "recent_searches"
    
    private var currentTerm = ""
    private var offset = 0
    private let limit = 20
    private var hasMoreData = true
    
    private let favouriteRepository: FavouriteRepositoryProtocol
    
    init(apiClass: ApiRequestProtocol = ApiRequestClass(), favouriteRepository: FavouriteRepositoryProtocol) {
        self.apiClass = apiClass
        self.favouriteRepository = favouriteRepository
        loadFavourites()
        loadRecentSearches()
    }
    
    func onSearchTextChanged() {
        searchTask?.cancel()
            
            guard !searchText.trimmingCharacters(in: .whitespaces).isEmpty else {
                songs = []
                return
            }
            
            searchTask = Task {
                try? await Task.sleep(nanoseconds: 500_000_000)
                
                if Task.isCancelled { return }
                
                await search(term: searchText)
            }
    }
    
    private func loadRecentSearches() {
        recentSearches = UserDefaults.standard.stringArray(forKey: recentKey) ?? []
    }
    
    private func saveRecentSearch(_ term: String) {
        
        var searches = recentSearches
        
        // Remove duplicate if exists
        searches.removeAll { $0.lowercased() == term.lowercased() }
        
        // Insert at top
        searches.insert(term, at: 0)
        
        // Keep only 5
        searches = Array(searches.prefix(5))
        
        recentSearches = searches
        UserDefaults.standard.set(searches, forKey: recentKey)
    }
    
    // MARK: - Initial Search
    
    func search(term: String) async {
        
        let cleaned = term.trimmingCharacters(in: .whitespaces)
            guard !cleaned.isEmpty else {
                songs = []
                return
            }
        
        currentTerm = cleaned
        offset = 0
        hasMoreData = true
        songs.removeAll()
        
        await fetchSongs()
        saveRecentSearch(cleaned)
    }
    
    // MARK: - Pagination
    
    func fetchNextPage() async {
        guard !isLoading, hasMoreData else { return }
        await fetchSongs()
    }
    
    // MARK: - Private Fetch
    
    private func fetchSongs() async {
        
        let endPoint = NetworkEndPoints.search(
            term: currentTerm,
            limit: limit,
            offset: offset
        )
        
        do {
            isLoading = true
            
            let response: SearchResponse =
                try await apiClass.sendRequest(with: endPoint)
            
            let newSongs = response.results
            
            songs.append(contentsOf: newSongs)
            
            offset += limit
            hasMoreData = !newSongs.isEmpty
            
            isLoading = false
            
        } catch {
            isLoading = false
            errorMessage = error.localizedDescription
        }
    }
    
    // MARK: - Load Existing Favourites
      
     func loadFavourites() {
          let favourites = favouriteRepository.fetchFavourites()
                  favouriteIDs = Set(favourites.map { Int($0.trackId) })
      }
      
      // MARK: - Toggle
      
      func toggleFavourite(_ song: SongDTO) {
          if favouriteIDs.contains(song.trackId) {
              favouriteRepository.remove(id: song.trackId)
              favouriteIDs.remove(song.trackId)
          } else {
              favouriteRepository.add(song: song)
              favouriteIDs.insert(song.trackId)
          }
      }
      
      func isFavourite(_ song: SongDTO) -> Bool {
          favouriteIDs.contains(song.trackId)
      }
}
