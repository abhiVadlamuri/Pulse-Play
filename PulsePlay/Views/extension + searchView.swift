//
//  songList.swift
//  PulsePlay
//
//  Created by Vadlamuri Abhisusant on 24/02/26.
//

import Foundation
import SwiftUI

extension SearchView {
    
    var songList: some View {
        List {
            ForEach(viewModel.songs) { song in
                NavigationLink {
                                   TrackDetailView(song: song)
                               } label: {
                                   SongRowView(
                                          song: song,
                                          isFavourite: viewModel.isFavourite(song)
                                      ) {
                                          viewModel.toggleFavourite(song)
                                      }
                               }
                .onAppear {
                    if song.id == viewModel.songs.last?.id {
                        Task {
                            await viewModel.fetchNextPage()
                        }
                    }
                }
            }
            
            if viewModel.isLoading {
                HStack {
                    Spacer()
                    ProgressView()
                    Spacer()
                }
            }
        }
    }
}

extension SearchView {
    
    var recentSearchSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            
            Text("Recent Searches")
                .font(.headline)
                .padding(.horizontal)
            
            ForEach(viewModel.recentSearches, id: \.self) { term in
                Button {
                    viewModel.searchText = term
                    viewModel.onSearchTextChanged()
                } label: {
                    HStack {
                        Image(systemName: "clock")
                            .foregroundColor(.gray)
                        
                        Text(term)
                            .foregroundColor(.primary)
                        
                        Spacer()
                    }
                    .padding(.horizontal)
                }
            }
            Spacer()
        }
        .padding(.vertical)
    }
}
