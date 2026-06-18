//
//  NewsService.swift
//  NewsApp
//
//  Created by Dimas Syuhada on 12/06/26.
//

import Foundation

protocol NewsServiceProtocol {
    func fetchNews(
        category: NewsCategory,
        completion: @escaping (Result<[Article], Error>) -> Void
    )
}

final class NewsService: NewsServiceProtocol {
    private let apiClient: APIClientProtocol

    init(apiClient: APIClientProtocol = APIClient()) {
        self.apiClient = apiClient
    }
    
    func fetchNews(
        category:NewsCategory,
        completion: @escaping (Result<[Article], Error>) -> Void) {
            apiClient.request(endpoint: .topHeadlines(category: category.rawValue)) { (result: Result<NewsResponse,Error>) in
            switch result {
            case .success(let response):
                completion(.success(response.articles))

            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
}
