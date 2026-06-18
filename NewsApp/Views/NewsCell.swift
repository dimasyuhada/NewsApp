//
//  NewsCell.swift
//  NewsApp
//
//  Created by Dimas Syuhada on 12/06/26.
//

import UIKit
import Foundation

final class NewsCell: UITableViewCell {
    static let identifier = "NewsCell"
    
    private let articleImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 12
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.numberOfLines = 2
        label.font = .systemFont(ofSize: 18, weight: .bold)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let authorLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14)
        label.textColor = .secondaryLabel
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let descLabel: UILabel = {
        let label = UILabel()
        label.numberOfLines = 3
        label.font = .systemFont(ofSize: 15)
        label.textColor = .label
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError()
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        articleImageView.image = nil
        titleLabel.text = nil
        authorLabel.text = nil
        descLabel.text = nil
    }
}

extension NewsCell {
    private func setupUI() {
        selectionStyle = .none
        contentView.addSubview(articleImageView)
        contentView.addSubview(titleLabel)
        contentView.addSubview(authorLabel)
        contentView.addSubview(descLabel)
        
        NSLayoutConstraint.activate([
            articleImageView.topAnchor.constraint(equalTo: contentView.topAnchor,constant: 12),
            articleImageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor,constant: 16),
            articleImageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor,constant: -16),
            articleImageView.heightAnchor.constraint(equalToConstant: 180),
            
            titleLabel.topAnchor.constraint( equalTo: articleImageView.bottomAnchor,constant: 12),
            titleLabel.leadingAnchor.constraint( equalTo: articleImageView.leadingAnchor),
            titleLabel.trailingAnchor.constraint(equalTo: articleImageView.trailingAnchor),
            
            authorLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8),
            authorLabel.leadingAnchor.constraint( equalTo: titleLabel.leadingAnchor),
            authorLabel.trailingAnchor.constraint(equalTo: titleLabel.trailingAnchor),
            
            descLabel.topAnchor.constraint(equalTo: authorLabel.bottomAnchor,constant: 8),
            descLabel.leadingAnchor.constraint( equalTo: titleLabel.leadingAnchor),
            descLabel.trailingAnchor.constraint(equalTo: titleLabel.trailingAnchor),
            descLabel.bottomAnchor.constraint( equalTo: contentView.bottomAnchor,constant: -12)
        ])
    }
    
    func configure(with article: Article) {
        titleLabel.text = article.title
        authorLabel.text = "Author: \(article.author ?? "Unknown")"
        descLabel.text =
            article.description
        loadImage(from: article.urlToImage )
    }
    
    func loadImage(from urlString: String?) {
        guard let urlString = urlString, let url = URL(string: urlString)
        else {
            return
        }

        URLSession.shared.dataTask(with: url) { [weak self] data, _, _ in
            guard let data = data, let image = UIImage(data: data)
            else {
                return
            }
            DispatchQueue.main.async {
                self?.articleImageView.image = image
            }
        }.resume()
    }
    
}
