//
//  Category.swift
//  NewsApp
//
//  Created by Dimas Syuhada on 14/06/26.
//

import Foundation

enum NewsCategory: String, CaseIterable {

    case business
    case entertainment
    case general
    case health
    case science
    case sports
    case technology

    var title: String {
        rawValue.capitalized
    }
}
