//
//  Endpoint.swift
//  NewsApp
//
//  Created by Dimas Syuhada on 12/06/26.
//

import Foundation

enum Endpoint {
    case topHeadlines(category: String)
    
    var url: URL? {
        let apiKey = "e2826d594e0a4dd4b4eeb584bcd5f289"
        
        switch self {
        case .topHeadlines(let category):
            return URL(
                string: "https://newsapi.org/v2/top-headlines?country=us&category=\(category)&apiKey=\(apiKey)"
            )
        }
        
    }
}
