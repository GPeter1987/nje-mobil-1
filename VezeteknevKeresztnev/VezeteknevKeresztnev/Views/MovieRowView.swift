import SwiftUI

struct MovieRowView: View {
    let movie: UpcomingMovie
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(movie.title ?? "Nincs cím").font(.headline)
            Text(movie.releaseDate ?? "-")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    List {
        MovieRowView(movie: .sample)
    }
}
