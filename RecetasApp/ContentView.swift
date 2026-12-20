import SwiftUI

// Punto de partida: reemplaza esta vista por tu TabView (P01 y P04).
struct ContentView: View {
    @State private var favoritesViewModel = FavoritesViewModel()

    var body: some View {
        TabView {
            RecipesView()
                .tabItem {
                    Label("Recetas", systemImage: "book")
                }

            FavoritesView()
                .tabItem {
                    Label("Mis favoritas", systemImage: "heart.fill")
                }
        }
        .environment(favoritesViewModel)
        .task {
            favoritesViewModel.startListening()
        }
        .onDisappear {
            favoritesViewModel.stopListening()
        }
    }
}

#Preview {
    ContentView()
}
