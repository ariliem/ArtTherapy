import Foundation

// MARK: - User Feedback Model
struct ArtworkFeedback: Codable {
    var rating: Int = 0
    var comment: String = ""
    var isFavorite: Bool = false

    var starsDisplay: String {
        guard rating > 0 else { return "Not rated yet" }
        let clamped = max(1, min(rating, 5))
        return String(repeating: "★", count: clamped) + String(repeating: "☆", count: 5 - clamped) + " (\(clamped)/5)"
    }

    var trimmedComment: String {
        comment.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    var hasComment: Bool {
        !trimmedComment.isEmpty
    }
}
