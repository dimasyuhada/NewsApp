//
//  NewsDetailViewModel.swift
//  NewsApp
//
//  Created by Dimas Syuhada on 12/06/26.
//

import Foundation

final class NewsDetailViewModel {

    private let article: Article

    init(article: Article) {
        self.article = article
    }

    var title: String {
        article.title
    }

    var author: String {
        article.author ?? "Unknown Author"
    }

    var content: String {
        article.content ?? "No content available"
    }

    var imageURL: URL? {
        guard let urlString = article.urlToImage else {
            return nil
        }
        return URL(string: urlString)
    }
    
    var articleURL: URL? {
        URL(string: article.url)
    }
}
