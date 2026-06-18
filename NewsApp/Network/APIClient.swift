//
//  APIClient.swift
//  NewsApp
//
//  Created by Dimas Syuhada on 12/06/26.
//

import Foundation

enum NetworkError: LocalizedError {
    case invalidURL
    case invalidResponse
    case decodingFailed
    
    var errorDesc: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL"

        case .invalidResponse:
            return "Invalid response from server"

        case .decodingFailed:
            return "Failed to decode API response"
        }
    }
}

protocol APIClientProtocol {
    func request<T: Decodable>( endpoint: Endpoint, completion: @escaping (Result<T, Error>) -> Void )
}

final class APIClient: APIClientProtocol {
    
    func request<T:Decodable>(
        endpoint: Endpoint,
        completion: @escaping (Result<T, any Error>) -> Void) {
        guard let url = endpoint.url else {
            completion(.failure(NetworkError.invalidURL))
            return
        }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            if let error {
                completion(.failure(error))
                return
            }
            guard let data else {
                completion(.failure(NetworkError.invalidResponse))
                return
            }
            do {
                let result = try JSONDecoder().decode(T.self, from: data)
                if let jsonString = String(data: data, encoding: .utf8) {
                    print("Response:", jsonString)
                }
                completion(.success(result))
            } catch {
                completion(.failure(NetworkError.decodingFailed))
            }
        }.resume()
    }
    
}
