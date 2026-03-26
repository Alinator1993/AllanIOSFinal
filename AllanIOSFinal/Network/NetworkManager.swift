//
//  NetworkManager.swift
//  AllanIOSFinal
//
//  Created by Allan Ntaate on 3/26/26.
//
 
import Foundation
 
protocol Networking {
    func fetchData<T: Decodable>(from urlString: String, as modelType: T.Type) async throws -> T
}
 
final class NetworkManager: Networking {
    private let urlSession: URLSession
    
    init(urlSession: URLSession = .shared) {
        self.urlSession = urlSession
    }
    
    func fetchData<T: Decodable>(from urlString: String, as modelType: T.Type) async throws -> T {
        guard let url = URL(string: urlString) else {
            throw NetworkError.invalidURL
        }
        
        let (data, urlResponse) = try await urlSession.data(from: url)
        
        guard let httpResponse = urlResponse as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }
        
        guard (200...299).contains(httpResponse.statusCode) else {
            throw NetworkError.invalidResponseCode
        }
        
        do {
            let decoded = try JSONDecoder().decode(modelType, from: data)
            return decoded
        } catch {
            print("Decoding failed: \(error)")
            throw NetworkError.parsingError(underlying: error)
        }
    }
}
