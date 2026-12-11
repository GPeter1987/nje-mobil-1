import SwiftUI

struct MovieDetailView: View {
    let movie: UpcomingMovie
    
    var body: some View {
        Text(movie.title ?? "Nincs cím")
            .font(.largeTitle)
            .bold()
            .multilineTextAlignment(.center)
            .padding()
            .navigationTitle("Részletek")
            .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        MovieDetailView(movie: .sample)
    }
}
