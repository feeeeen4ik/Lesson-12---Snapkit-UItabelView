//
//  Artists.swift
//  Lesson 12 - Snapkit UItabelView
//
//  Created by Феликс on 04.11.2025.
//

import Foundation

struct Artist {
    var name: String
    var album: String
    var picture: String
    
    static func getArtists() -> [Artist] {
        [
            Artist(name: "Ac/Dc", album: "The Razor's Edge", picture: "Razorsedge"),
            Artist(name: "System of a down", album: "Hypnotize", picture: "Hypnotize"),
            Artist(name: "Tritia", album: "Аффект", picture: "Аффект"),
            Artist(name: "Король и Шут", album: "Акустический альбом", picture: "Акустический альбом"),
            Artist(name: "Звери", album: "Районы-кварталы", picture: "Районы-кварталы"),
            Artist(name: "Anacondaz", album: "Мои дети не будут скучать", picture: "Мои дети не будут скучать"),
            Artist(name: "Sum 41", album: "Screaming bloody murderes", picture: "Screaming bloody murder")
        ]
            
    }
    
}
