//
//  NewsListViewModel.swift
//  NewsApp
//
//  Created by Dimas Syuhada on 12/06/26.
//

import Foundation

final class NewsListViewModel {
    private let categoryService: CategoryServiceProtocol
    private let newsService: NewsServiceProtocol
    
    private(set) var articles: [Article] = []
    private(set) var categories: [NewsCategory] = NewsCategory.allCases
    
    private(set) var selectedCategory: NewsCategory = .general
    
    var onLoadingStateChange: ((Bool) -> Void)?
    var onDataUpdated: (() -> Void)?
    var onArticlesUpdated: (() -> Void)?
    var onError: ((String) -> Void)?
    
    init(newsService: NewsServiceProtocol = NewsService(), categoryService: CategoryServiceProtocol = CategoryService()) {
        self.newsService = newsService
        self.categoryService = categoryService
    }
    
    func loadInitialData() {
        fetchNews(category: selectedCategory)
    }

    func selectCategory(at index: Int) {
        guard categories.indices.contains(index) else {
            return
        }

        selectedCategory = categories[index]
        fetchNews(category: selectedCategory)
    }
    
    func fetchNews(category: NewsCategory) {
        onLoadingStateChange?(true)
        
        newsService.fetchNews(category: category) { [weak self] result in
            guard let self = self else {return}
            DispatchQueue.main.async {
                self.onLoadingStateChange?(false)
                switch result {
                    case .success(let articles):
                        self.articles = articles
                        self.onArticlesUpdated?()
                    case .failure(let error):
                        self.onError?(error.localizedDescription)
                }
            }
        }
    }
    
    func loadCategories() {
        categoryService.fetchCategories { [weak self] result in
            switch result {
            case .success(let categories):
                self?.categories = categories
            case .failure(let error):
                self?.onError?(error.localizedDescription)
            }
        }
    }
    
    func numberRows() -> Int {
        articles.count
    }
    
    func article(at index: Int) -> Article {
        articles[index]
    }
    
    func numberOfCategories() -> Int {
        categories.count
    }

    func category(at index: Int) -> NewsCategory {
        categories[index]
    }
    
    func numberOfArticles() -> Int {
        return articles.count
    }
    
    func isSelectedCategory(at index: Int) -> Bool {
        guard categories.indices.contains(index) else {
            return false
        }
        return categories[index] == selectedCategory
    }
    
    
}
