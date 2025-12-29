import SwiftUI
import Foundation
import Combine


struct ContentView: View {
    @StateObject private var viewModel = CatViewModel()
    @StateObject private var settings = SettingsManager()
    
    var body: some View {
        NavigationView {
            ZStack {
                // Використання кольору з налаштувань
                settings.getThemeColor().opacity(0.15).ignoresSafeArea()
                
                VStack {
                    if viewModel.isLoading && viewModel.cats.isEmpty {
                        ProgressView("Завантаження...")
                    } else {
                        List(viewModel.cats) { cat in
                            CatCardView(
                                cat: cat,
                                fontSize: settings.fontSize,
                                accentColor: settings.getThemeColor()
                            )
                            .listRowBackground(Color.clear)
                            .listRowSeparator(.hidden)
                        }
                        .listStyle(.plain)
                    }
                }
            }
            .navigationTitle("Cats Cache 🐾")
            .toolbar {
                NavigationLink(destination: SettingsView(settings: settings)) {
                    Image(systemName: "slider.horizontal.3")
                        .foregroundColor(settings.getThemeColor())
                }
            }
            .onAppear {
                viewModel.loadData()
            }
        }
    }
}
