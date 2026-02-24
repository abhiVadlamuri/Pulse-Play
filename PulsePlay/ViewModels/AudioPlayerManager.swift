//
//  AudioPlayerManager.swift
//  PulsePlay
//
//  Created by Vadlamuri Abhisusant on 24/02/26.
//

import AVFoundation
import Foundation
internal import Combine

@MainActor
final class AudioPlayerManager: ObservableObject {
    
    private var player: AVPlayer?
    @Published var isPlaying = false
    
    func togglePlayback(urlString: String?) {
        guard let urlString,
              let url = URL(string: urlString) else { return }
        
        if isPlaying {
            pause()
        } else {
            play(url: url)
        }
    }
    
    private func play(url: URL) {
        player = AVPlayer(url: url)
        player?.play()
        isPlaying = true
    }
    
    func pause() {
        player?.pause()
        isPlaying = false
    }
    
    func stop() {
        player?.pause()
        player = nil
        isPlaying = false
    }
}
