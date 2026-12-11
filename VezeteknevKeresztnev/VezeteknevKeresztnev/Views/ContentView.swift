import SwiftUI

struct ContentView: View {
    
    @StateObject private var client = MovieClient();
    
    var body: some View {
        NavigationStack {
            List(client.movies) { movie in
                NavigationLink {
                    MovieDetailView(movie: movie)
                } label: {
                    MovieRowView(movie: movie)
                }
                
            }
            .navigationTitle("Hamarosan")
            .task {
                await loadMovies()
            }
            .refreshable {
                await loadMovies()
            }
            .overlay {
                if let message = client.errorMessage {
                    VStack(spacing: 8) {
                        Image(systemName: "exclamationmark.triangle")
                            .font(.largeTitle)
                        Text("Hiba történt:")
                        Text(message)
                            .font(.caption)
                    }
                    .foregroundStyle(.red)
                    .padding()
                } else if client.movies.isEmpty {
                    ProgressView("Betöltés...")
                }
            }
        }
    }
    
    private func loadMovies() async {
        do {
            client.errorMessage = nil
            _ = try await client.getUpcomingMovies()
        } catch {
            client.errorMessage = error.localizedDescription
            print("HIBA: \(error)")
        }
    }
}

#Preview {
    ContentView()
}
