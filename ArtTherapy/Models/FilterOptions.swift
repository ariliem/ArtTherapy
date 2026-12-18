import Foundation

// MARK: - Artwork Category Enum
enum ArtworkCategory: Int, CaseIterable {
    case all = 0
    case painting = 1
    case sculpture = 2
    case print = 3

    var title: String {
        switch self {
        case .all: return "All"
        case .painting: return "Paintings"
        case .sculpture: return "Sculptures"
        case .print: return "Prints"
        }
    }

    func matches(_ artworkType: String?) -> Bool {
        if self == .all { return true }
        guard let type = artworkType?.lowercased() else { return false }

        switch self {
        case .all:
            return true
        case .painting:
            return type.contains("painting")
        case .sculpture:
            return type.contains("sculpture")
        case .print:
            return type.contains("print") || type.contains("drawing")
        }
    }
}

// MARK: - Sort Order Enum
enum ArtworkSortOrder: Int, CaseIterable {
    case defaultOrder = 0
    case oldestFirst = 1
    case newestFirst = 2
}

// MARK: - Screen State Enum
enum ScreenState {
    case loading
    case loaded
    case error(String)
}

// MARK: - Filter Options Model
struct FilterOptions {
    var sortOrder: ArtworkSortOrder = .defaultOrder
    var onlyOnView: Bool = false
    var onlyFavorites: Bool = false

    var isActive: Bool {
        return sortOrder != .defaultOrder || onlyOnView || onlyFavorites
    }
}
