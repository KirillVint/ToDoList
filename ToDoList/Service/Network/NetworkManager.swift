//
//  NetworkManager.swift
//  ToDoList
//
//  Created by Кирилл Винтюрин on 14.09.2025.
//
import Foundation

protocol NetworkManaging {
    func fetchData<T: Decodable>(_ urlString: String, completion: @escaping (Result<T, NetworkError>) -> Void)
}

final class NetworkManager: NetworkManaging {
    static let shared = NetworkManager()
    
    private let session: URLSession
    private let decoder: JSONDecoder
    
    init(session: URLSession = .shared, decoder: JSONDecoder = JSONDecoder()) {
        self.session = session
        self.decoder = decoder
    }
    
    func fetchData<T: Decodable>(_ urlString: String, completion: @escaping (Result<T, NetworkError>) -> Void) {
        guard let url = URL(string: urlString) else {
            DispatchQueue.main.async { completion(.failure(.invalidURL)) }
            return
        }
        
        let request = createRequest(for: url)
        performRequest(request, completion: completion)
    }
    
    private func createRequest(for url: URL) -> URLRequest {
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.timeoutInterval = 30
        return request
    }
    
    private func performRequest<T: Decodable>(_ request: URLRequest, completion: @escaping (Result<T, NetworkError>) -> Void) {
        session.dataTask(with: request) { [weak self] data, response, error in
            guard let self else { return }
            
            if error != nil {
                self.dispatchResult(.failure(.networkError), completion: completion)
                return
            }
            
            guard let data = data else {
                self.dispatchResult(.failure(.noData), completion: completion)
                return
            }
            
            self.decodeData(data, completion: completion)
        }.resume()
    }
    
    private func decodeData<T: Decodable>(_ data: Data, completion: @escaping (Result<T, NetworkError>) -> Void) {
        DispatchQueue.global(qos: .userInitiated).async { [weak self] in
            guard let self else { return }
            
            do {
                let decodedData = try self.decoder.decode(T.self, from: data)
                self.dispatchResult(.success(decodedData), completion: completion)
            } catch {
                self.dispatchResult(.failure(.decodingFailed), completion: completion)
            }
        }
    }
    
    private func dispatchResult<T>(_ result: Result<T, NetworkError>, completion: @escaping (Result<T, NetworkError>) -> Void) {
        DispatchQueue.main.async {
            completion(result)
        }
    }
}
