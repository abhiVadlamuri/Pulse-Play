//
//  SongRowView.swift
//  PulsePlay
//
//  Created by Vadlamuri Abhisusant on 24/02/26.
//

import SwiftUI

struct SongRowView: View {
    
    let song: SongDTO
    let isFavourite: Bool
    let onFavouriteTap: () -> Void
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            
            // 🎨 Artwork
            AsyncImage(url: URL(string: song.artworkUrl100 ?? "")) { image in
                image
                    .resizable()
                    .scaledToFill()
            } placeholder: {
                Color.gray.opacity(0.2)
            }
            .frame(width: 60, height: 60)
            .clipShape(RoundedRectangle(cornerRadius: 8))
            
            // 🎵 Song Info
            VStack(alignment: .leading, spacing: 4) {
                
                // Track Name
                Text(song.trackName ?? "Unknown Track")
                    .font(.headline)
                    .lineLimit(1)
                
                // Artist Name
                Text(song.artistName ?? "Unknown Artist")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .lineLimit(1)
                
                // Album Name
                Text(song.collectionName ?? "Unknown Album")
                    .font(.caption)
                    .foregroundColor(.gray)
                    .lineLimit(1)
            }
            
            Spacer()
            
            Button(action: onFavouriteTap) {
                            Image(systemName: isFavourite ? "heart.fill" : "heart")
                                .foregroundColor(.red)
                        }
                        .buttonStyle(.plain)
        }
        .padding(.vertical, 6)
    }
}
