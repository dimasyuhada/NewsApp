//
//  CategoryCell.swift
//  NewsApp
//
//  Created by Dimas Syuhada on 18/06/26.
//

import UIKit
import Foundation

final class CategoryCell: UICollectionViewCell {
    
    static let identifier = "CategoryCell"
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.font = .systemFont(
            ofSize: 14,
            weight: .medium
        )
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Lifecycle

    override func prepareForReuse() {
        super.prepareForReuse()
        titleLabel.text = nil
    }
}


extension CategoryCell {
    func setupUI(){
        contentView.addSubview(titleLabel)
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: contentView.topAnchor,constant:8),
            titleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor,constant: 12),
            titleLabel.trailingAnchor.constraint(equalTo:contentView.trailingAnchor,constant:-12),
            titleLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor,constant: -8)
        ])

        contentView.layer.cornerRadius = 16
        contentView.layer.borderWidth = 1

        updateAppearance(
            isSelected: false
        )
    }
    
    func configure(with category: NewsCategory,isSelected: Bool) {
        titleLabel.text = category.title
        updateAppearance(
            isSelected: isSelected
        )
    }
    
    func updateAppearance(isSelected: Bool) {
        if isSelected {
            contentView.backgroundColor = .systemBlue
            contentView.layer.borderColor = UIColor.systemBlue.cgColor
            titleLabel.textColor = .white
        } else {
            contentView.backgroundColor = .systemBackground
            contentView.layer.borderColor = UIColor.systemGray4.cgColor
            titleLabel.textColor = .label
        }
    }
}
