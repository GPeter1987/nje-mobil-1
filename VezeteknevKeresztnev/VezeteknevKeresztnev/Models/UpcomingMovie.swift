import Foundation

nonisolated struct UpcomingMovie: Codable, Identifiable, Hashable {
    var id: Int
    var title: String?
    var originalTitle: String?
    var overview: String?
    var releaseDate: String?
    var posterPath: String?
    var voteAverage: Double?
    
    nonisolated enum CodingKeys: String, CodingKey {
        case id
        case title
        case overview
        case originalTitle = "original_title"
        case releaseDate = "release_date"
        case posterPath = "poster_path"
        case voteAverage = "vote_average"
    }
}

extension UpcomingMovie {
    static let sample = UpcomingMovie(
        id: 912649,
        title: "Venom: Az utolsó menet",
        originalTitle: "Venom: the last dance",
        overview: "Eddie és venom menekül...",
        releaseDate: "2024-10-22",
        posterPath: nil,
        voteAverage: 6.5
    )
}
