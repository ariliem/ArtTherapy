//
//  Artwork.swift
//  ArtTherapy
//
//  Created by MacBook PRO on 13.12.2026.
//

import Foundation


struct ArtworksResponse: Codable {
    let data: [Artwork]
}


struct Artwork: Codable {
    let id: Int
    let title: String
    let artistTitle: String?
    let dateDisplay: String?
    let dateStart: Int?
    let mediumDisplay: String?
    let dimensions: String?
    let artworkTypeTitle: String?
    let isOnView: Bool
    let imageId: String?
    let shortDescription: String?

    enum CodingKeys: String, CodingKey {
        case id
        case title
        case artistTitle = "artist_title"
        case dateDisplay = "date_display"
        case dateStart = "date_start"
        case mediumDisplay = "medium_display"
        case dimensions
        case artworkTypeTitle = "artwork_type_title"
        case isOnView = "is_on_view"
        case imageId = "image_id"
        case shortDescription = "short_description"
    }


    var displayArtist: String {
        guard let artist = artistTitle, !artist.isEmpty else {
            return "Unknown Artist"
        }
        return artist
    }

    var displayYear: String {
        guard let date = dateDisplay, !date.isEmpty else {
            return "Date unknown"
        }
        return date
    }

    var thumbnailURL: URL? {
        guard let imageId = imageId else { return nil }
        return URL(string: "https://www.artic.edu/iiif/2/\(imageId)/full/400,/0/default.jpg")
    }

    var fullImageURL: URL? {
        guard let imageId = imageId else { return nil }
        return URL(string: "https://www.artic.edu/iiif/2/\(imageId)/full/843,/0/default.jpg")
    }
}
