import Foundation

// MARK: - Local Storage for Ratings, Comments, and Favorites
final class FeedbackStorage {
    static let shared = FeedbackStorage()
    private init() {}

    private let storageKey = "art_therapy_user_feedback_v1"
    private let defaults = UserDefaults.standard

    private func loadAll() -> [String: ArtworkFeedback] {
        guard let data = defaults.data(forKey: storageKey),
              let decoded = try? JSONDecoder().decode([String: ArtworkFeedback].self, from: data) else {
            return [:]
        }
        return decoded
    }

    private func saveAll(_ dictionary: [String: ArtworkFeedback]) {
        guard let data = try? JSONEncoder().encode(dictionary) else { return }
        defaults.set(data, forKey: storageKey)
    }

    func feedback(for artworkId: Int) -> ArtworkFeedback {
        let all = loadAll()
        return all[String(artworkId)] ?? ArtworkFeedback()
    }

    func save(_ feedback: ArtworkFeedback, for artworkId: Int) {
        var all = loadAll()
        all[String(artworkId)] = feedback
        saveAll(all)
    }

    func toggleFavorite(for artworkId: Int) -> Bool {
        var current = feedback(for: artworkId)
        current.isFavorite.toggle()
        save(current, for: artworkId)
        return current.isFavorite
    }

    func isFavorite(artworkId: Int) -> Bool {
        return feedback(for: artworkId).isFavorite
    }
}
