//
//  NetworkManager.swift
//  ToDoList
//
//  Created by Кирилл Винтюрин on 14.09.2025.
//
import Foundation

class NetworkManager {
    static let shared = NetworkManager()
    
    func fetchData<T: Decodable>(_ urlString: String, completion: @escaping (Result<T, NetworkError>) -> Void) {
        
        guard let url = URL(string: urlString) else {
            completion(.failure(.invalidURL))
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        
        URLSession.shared.dataTask(with: request) { data, _, error in
            DispatchQueue.main.async {
                guard error == nil else {
                    completion(.failure(.networkError))
                    return
                }
                
                guard let data else {
                    completion(.failure(.noData))
                    return
                }
                
                do {
                    let decoderData = try JSONDecoder().decode(T.self, from: data)
                    completion(.success(decoderData))
                } catch {
                    completion(.failure(.decodingFailed))
                }
            }
        }.resume()
    }
}
