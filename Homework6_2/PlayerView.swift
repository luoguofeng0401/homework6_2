//
//  PlayerView.swift
//  Homework6_2
//
//  Created by Guofeng Luo on 2026/7/28.
//

import SwiftUI
import AVKit

struct PlayerView: View {
    let song: Song

    @State private var player: AVPlayer

    init(song: Song) {
        self.song = song
        _player = State(initialValue: AVPlayer(url: song.url))
    }

    var body: some View {
        VideoPlayer(player: player)
            .navigationTitle(song.name)
            .navigationBarTitleDisplayMode(.inline)
            .onAppear {
                player.play()
            }
            .onDisappear {
                player.pause()
            }
    }
}
