//
//  ContentView.swift
//  Homework6_2
//
//  Created by Guofeng Luo on 2026/7/28.
//

import SwiftUI


struct ContentView: View {

    var body: some View {
        NavigationStack {
            List(Song.all) { song in
                NavigationLink {
                    PlayerView(song: song)
                } label: {
                    Label(song.name, systemImage: "music.note")
                }
            }
            .navigationTitle("歌曲")
        }
    }
}

#Preview {
    ContentView()
}
