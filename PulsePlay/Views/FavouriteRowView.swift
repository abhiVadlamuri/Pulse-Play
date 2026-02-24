//
//  FavouriteRowView.swift
//  PulsePlay
//
//  Created by Vadlamuri Abhisusant on 24/02/26.
//

import SwiftUI

struct FavouriteRowView: View {
    
    let song: FavouriteSong
    
    var body: some View {
        HStack(spacing: 12) {
            
            AsyncImage(url: URL(string: song.artworkUrl ?? "")) { image in
                image.resizable()
            } placeholder: {
                Color.gray.opacity(0.2)
            }
            .frame(width: 60, height: 60)
            .clipShape(RoundedRectangle(cornerRadius: 8))
            
            VStack(alignment: .leading) {
                Text(song.trackName ?? "")
                    .font(.headline)
                
                Text(song.artistName ?? "")
                    .foregroundColor(.secondary)
                
                Text(song.collectionName ?? "")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            
            Spacer()
        }
        .padding(.vertical, 6)
    }
}
