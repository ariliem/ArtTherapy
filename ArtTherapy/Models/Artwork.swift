import Foundation

// MARK: - API Response Wrapper
struct ArtworksResponse: Codable {
    let data: [Artwork]
    let config: APIConfig?
}

struct APIConfig: Codable {
    let iiifUrl: String?

    enum CodingKeys: String, CodingKey {
        case iiifUrl = "iiif_url"
    }
}

// MARK: - Artwork Model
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

    // MARK: - Computed Properties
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

    var displayMedium: String {
        guard let medium = mediumDisplay, !medium.isEmpty else {
            return "Medium not specified"
        }
        return medium
    }

    var displayDimensions: String {
        guard let dims = dimensions, !dims.isEmpty else {
            return "Dimensions unknown"
        }
        return dims
    }

    var displayDescription: String {
        guard let desc = shortDescription, !desc.isEmpty else {
            return "This artwork is part of the permanent collection of the Art Institute of Chicago. Detailed historical commentary is currently unavailable in the digital archive."
        }
        return desc.replacingOccurrences(of: "<[^>]+>", with: "", options: .regularExpression)
    }

    var thumbnailURL: URL? {
        guard let imageId = imageId else { return nil }
        return URL(string: "https://www.artic.edu/iiif/2/\(imageId)/full/200,/0/default.jpg")
    }

    var fullImageURL: URL? {
        guard let imageId = imageId else { return nil }
        return URL(string: "https://www.artic.edu/iiif/2/\(imageId)/full/600,/0/default.jpg")
    }
}
