//
//  Song.swift
//  Homework6_2
//
//  Created by Guofeng Luo on 2026/7/28.
//

import Foundation

struct Song: Identifiable {
    let id = UUID()
    let name: String
    let url: URL
}

extension Song {
    /// The songs bundled in the app's Resources folder.
    static let all: [Song] = {
        let fileNames = ["你好不好", "疼愛", "真英雄"]
        return fileNames.compactMap { name in
            guard let url = Bundle.main.url(forResource: name, withExtension: "mp4") else {
                return nil
            }
            return Song(name: name, url: url)
        }
    }()
}
