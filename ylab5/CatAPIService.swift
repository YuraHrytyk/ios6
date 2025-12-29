import Foundation
import Combine


class CatAPIService {
    func fetchCats(completion: @escaping (Result<[CatImage], Error>) -> Void) {
        let urlString = "https://api.thecatapi.com/v1/images/search?limit=10"
        guard let url = URL(string: urlString) else { return }
        
        URLSession.shared.dataTask(with: url) { data, _, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            guard let data = data else { return }
            do {
                let cats = try JSONDecoder().decode([CatImage].self, from: data)
                DispatchQueue.main.async { completion(.success(cats)) }
            } catch {
                completion(.failure(error))
            }
        }.resume()
    }
}
