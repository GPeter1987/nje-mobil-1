import Foundation

nonisolated struct UpcomingMovieResponse: Codable {
    var dates: Dates?
    var page: Int?
    var results: [UpcomingMovie]?
    var totalPages: Int?
    var totalResults: Int?
    
    nonisolated enum CodingKeys: String, CodingKey {
        case dates
        case page
        case results
        case totalPages = "total_pages"
        case totalResults = "total_results"
    }
}

nonisolated struct Dates: Codable {
    var maximum: String?
    var minimum: String?
    
    nonisolated enum CodingKeys: String, CodingKey {
        case maximum
        case minimum
    }
}
