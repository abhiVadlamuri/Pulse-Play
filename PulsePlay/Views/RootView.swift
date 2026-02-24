//
//  ContentView.swift
//  PulsePlay
//
//  Created by Vadlamuri Abhisusant on 24/02/26.
//

import SwiftUI
import CoreData

struct RootView: View {
    @Environment(\.managedObjectContext) private var viewContext

    var body: some View {
        let repository = CoreDataFavouriteRepository(context: viewContext)
        TabView {
            SearchView(viewModel: SearchViewModel(favouriteRepository: repository))
                .tabItem {
                    Image(systemName: "magnifyingglass")
                }
            
            FavouritesView(viewModel: FavouritesViewModel(favouriteRepository: repository))
                .tabItem {
                    Image(systemName: "star.fill")
                }
        }
    }

}

