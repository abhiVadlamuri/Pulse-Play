//
//  SearchView.swift
//  PulsePlay
//
//  Created by Vadlamuri Abhisusant on 24/02/26.
//

import SwiftUI

struct SearchView<ViewModel: SearchViewModelProtocol>: View {
    
    @StateObject  var viewModel: ViewModel
    
    init(viewModel: ViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }
    var body: some View {
                
        NavigationStack {
            ZStack {
                
                // Background
                Color(.systemGroupedBackground)
                    .ignoresSafeArea()
                
                content
            }
            .navigationTitle("Search")
            .searchable(text: $viewModel.searchText,
                        placement: .navigationBarDrawer(displayMode: .always),
                        prompt: "Artist or track")
            .onChange(of: viewModel.searchText) { _, _ in
                viewModel.onSearchTextChanged()
            }
        }

        .onAppear {
            viewModel.loadFavourites()
        }
    }
    
    @ViewBuilder
    private var content: some View {
        
        if viewModel.searchText.isEmpty && !viewModel.recentSearches.isEmpty {
               recentSearchSection
           }
        else if viewModel.isLoading && viewModel.songs.isEmpty {
            Spacer()
            ProgressView("Loading...")
            Spacer()
        }
        else if viewModel.songs.isEmpty {
            Spacer()
            Text("No results")
             .foregroundColor(.gray)
            Spacer()
        }
        else {
            songList
        }
    }
}




