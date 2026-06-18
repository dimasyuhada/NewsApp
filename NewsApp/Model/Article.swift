//
//  Article.swift
//  NewsApp
//
//  Created by Dimas Syuhada on 12/06/26.
//

import Foundation

struct NewsResponse: Decodable {
    let status: String
    let totalResults: Int
    let articles: [Article]
}

struct Article: Decodable {
    let title: String
    let author: String?
    let content: String?
    let description: String?
    let url: String
    let urlToImage: String?
    let publishedAt: String
}
