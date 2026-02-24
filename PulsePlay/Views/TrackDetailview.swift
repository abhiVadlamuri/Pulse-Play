//
//  TrackDetailview.swift
//  PulsePlay
//
//  Created by Vadlamuri Abhisusant on 24/02/26.
//

import SwiftUI

struct TrackDetailView: View {
    
    let song: SongDTO
    @StateObject private var audioManager = AudioPlayerManager()
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                
                // Artwork
                AsyncImage(url: URL(string: song.artworkUrl100 ?? "")) { image in
                    image
                        .resizable()
                        .scaledToFill()
                } placeholder: {
                    Color.gray.opacity(0.2)
                }
                .frame(width: 250, height: 250)
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .padding(.top)
                
                // Track Name
                Text(song.trackName ?? "Unknown Track")
                    .font(.title2)
                    .bold()
                    .multilineTextAlignment(.center)
                
                // Artist
                Text(song.artistName ?? "Unknown Artist")
                    .font(.headline)
                    .foregroundColor(.secondary)
                
                // Album
                Text(song.collectionName ?? "Unknown Album")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                
                Divider()
                
                // Extra Info
                infoRow(title: "Genre", value: song.primaryGenreName)
                infoRow(title: "Release Date", value: formattedDate(song.releaseDate))
                infoRow(title: "Price", value: formattedPrice)
                
                // ▶️ Play Button
                if song.previewUrl != nil {
                    Button {
                        audioManager.togglePlayback(urlString: song.previewUrl)
                    } label: {
                        HStack {
                            Image(systemName: audioManager.isPlaying ? "pause.fill" : "play.fill")
                            Text(audioManager.isPlaying ? "Pause Preview" : "Play Preview")
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    .padding(.top)
                }
                
                Spacer()
            }
            .padding()
        }
        .navigationTitle("Track Details")
        .navigationBarTitleDisplayMode(.inline)
        .onDisappear {
            audioManager.stop()
        }
    }
}

private extension TrackDetailView {
    
    func infoRow(title: String, value: String?) -> some View {
        HStack {
            Text(title)
                .fontWeight(.semibold)
            Spacer()
            Text(value ?? "N/A")
                .foregroundColor(.secondary)
        }
    }
    
    var formattedPrice: String {
        guard let price = song.trackPrice,
              let currency = song.currency else {
            return "N/A"
        }
        return "\(currency) \(price)"
    }
    
    func formattedDate(_ dateString: String?) -> String {
        guard let dateString,
              let date = ISO8601DateFormatter().date(from: dateString) else {
            return "N/A"
        }
        
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: date)
    }
}
