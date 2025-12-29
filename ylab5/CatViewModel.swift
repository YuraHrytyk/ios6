import SwiftUI
import Foundation
import Combine

class CatViewModel: ObservableObject {
    @Published var cats: [CatImage] = []
    @Published var isLoading: Bool = false
    
    private let service = CatAPIService()
    private let localFileName = "saved_cats.json"
    
    // Отримання шляху до файлу в Documents
    private var localPath: URL? {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first?
            .appendingPathComponent(localFileName)
    }
    
    func loadData() {
        isLoading = true
        // 1. Спочатку завантажуємо з файлу (кеш)
        loadFromStorage()
        
        // 2. Оновлюємо з мережі
        service.fetchCats { [weak self] result in
            DispatchQueue.main.async {
                self?.isLoading = false
                if case .success(let newCats) = result {
                    self?.cats = newCats
                    self?.saveToStorage(newCats) // Зберігаємо нові дані
                }
            }
        }
    }
    
    private func saveToStorage(_ data: [CatImage]) {
        guard let url = localPath else { return }
        if let encoded = try? JSONEncoder().encode(data) {
            try? encoded.write(to: url) // Запис у файлову систему
        }
    }
    
    private func loadFromStorage() {
        guard let url = localPath, FileManager.default.fileExists(atPath: url.path) else { return }
        if let data = try? Data(contentsOf: url),
           let decoded = try? JSONDecoder().decode([CatImage].self, from: data) {
            self.cats = decoded // Читання з файлової системи
        }
    }
}
