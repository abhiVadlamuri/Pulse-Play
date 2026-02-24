//
//  FavouritesView.swift
//  PulsePlay
//
//  Created by Vadlamuri Abhisusant on 24/02/26.
//

import SwiftUI

struct FavouritesView<ViewModel: FavouritesViewModel>: View {
    
    @StateObject var viewModel: ViewModel
    
    init(viewModel: ViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }
    
    var body: some View {
        NavigationStack {
            Group {
                if viewModel.favourites.isEmpty {
                    emptyState
                } else {
                    favouritesList
                }
            }
            .navigationTitle("Favourites")
            .onAppear {
                viewModel.loadFavourites()
            }
        }
    }
}

private extension FavouritesView {
    
    var favouritesList: some View {
        List {
            ForEach(viewModel.favourites) { song in
                
                NavigationLink {
                    TrackDetailView(
                        song: viewModel.mapToDTO(song)
                    )
                } label: {
                    FavouriteRowView(song: song)
                }
            }
            .onDelete(perform: delete)
        }
        .listStyle(.plain)
    }
}

private extension FavouritesView {
    
    var emptyState: some View {
        VStack(spacing: 16) {
            Image(systemName: "heart.slash")
                .font(.largeTitle)
                .foregroundColor(.gray)
            
            Text("No Favourites Yet")
                .font(.headline)
            
            Text("Songs you like will appear here.")
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .multilineTextAlignment(.center)
        .padding()
    }
}

private extension FavouritesView {
    
    func delete(at offsets: IndexSet) {
        for index in offsets {
            let song = viewModel.favourites[index]
            viewModel.removeFavourite(id: Int(song.trackId))
        }
    }
}

