import Foundation
import Combine

@MainActor
class MovieClient: ObservableObject {
    
    @Published var movies: [UpcomingMovie] = []
    @Published var errorMessage: String? = nil
    
    private let apiKey = ""
    private let baseURL = "https://api.themoviedb.org/3"
    
    func getUpcomingMovies() async throws -> UpcomingMovieResponse {
        guard let url = URL(string: "\(baseURL)/movie/upcoming?api_key=\(apiKey)&language=hu-HU&page=1") else {
            throw URLError(.badURL)
        }
        
        let(data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }
        
        let decoded = try JSONDecoder().decode(UpcomingMovieResponse.self, from: data)
        
        movies = decoded.results ?? []
        
        return decoded
    }
}
