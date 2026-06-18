//
//  CategoryService.swift
//  NewsApp
//
//  Created by Dimas Syuhada on 14/06/26.
//

import Foundation

protocol CategoryServiceProtocol {
    func fetchCategories(
        completion: @escaping (Result<[NewsCategory], Error>) -> Void
    )
}

final class CategoryService: CategoryServiceProtocol {
    func fetchCategories(
        completion: @escaping (Result<[NewsCategory], Error>) -> Void
    ) {
        completion(
            .success(NewsCategory.allCases)
        )
    }
    
    
}
