//
//  ArtAPIService.swift
//  ArtTherapy
//
//  Created by MacBook PRO on 13.12.2026.
//

import Foundation


enum NetworkError: LocalizedError {
    case invalidURL
    case noData
    case serverError(Int)
    case decodingError

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid API URL."
        case .noData:
            return "No data received from the museum server."
        case .serverError(let code):
            return "Server returned an error (code \(code))."
        case .decodingError:
            return "Failed to process artworks data."
        }
    }
}


final class ArtAPIService {
    static let shared = ArtAPIService()
    private init() {}

    private let baseURL = "https://api.artic.edu/api/v1/artworks"

    func fetchArtworks(completion: @escaping (Result<[Artwork], NetworkError>) -> Void) {
        let fields = "id,title,artist_title,date_display,date_start,medium_display,dimensions,artwork_type_title,is_on_view,image_id,short_description"
        let urlString = "\(baseURL)?limit=40&fields=\(fields)"

        guard let url = URL(string: urlString) else {
            completion(.failure(.invalidURL))
            return
        }

        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            if error != nil {
                completion(.failure(.noData))
                return
            }

            if let httpResponse = response as? HTTPURLResponse,
               !(200...299).contains(httpResponse.statusCode) {
                completion(.failure(.serverError(httpResponse.statusCode)))
                return
            }

            guard let data = data else {
                completion(.failure(.noData))
                return
            }

            do {
                let decodedResponse = try JSONDecoder().decode(ArtworksResponse.self, from: data)
             
                let validArtworks = decodedResponse.data.filter { $0.imageId != nil }
                completion(.success(validArtworks))
            } catch {
                completion(.failure(.decodingError))
            }
        }

        task.resume()
    }
}
