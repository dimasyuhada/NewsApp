//
//  NewsDetailViewController.swift
//  NewsApp
//
//  Created by Dimas Syuhada on 12/06/26.
//

import UIKit
import Foundation
import SafariServices

final class NewsDetailViewController: UIViewController {
    private let viewModel: NewsDetailViewModel

    private let scrollView = UIScrollView()
    private let contentView = UIView()

    private let imgView = UIImageView()
    private let titleLabel = UILabel()
    private let authorLabel = UILabel()
    private let contentLabel = UILabel()
    
    private let readMoreBtn: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Read Full Article",for: .normal)
        button.titleLabel?.font = .boldSystemFont(ofSize: 16)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    init(viewModel: NewsDetailViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError()
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        
        setupUI()
        populateData()
        
        readMoreBtn.addTarget(self, action: #selector(readMoreTapped), for: .touchUpInside)
    }
    
}

//MARK: Setup View
extension NewsDetailViewController {
    private func setupUI() {
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        
        [imgView,titleLabel,authorLabel,contentLabel,readMoreBtn].forEach(contentView.addSubview)
        
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false

        imgView.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        authorLabel.translatesAutoresizingMaskIntoConstraints = false
        contentLabel.translatesAutoresizingMaskIntoConstraints = false

        titleLabel.numberOfLines = 0
        titleLabel.font = .boldSystemFont(ofSize: 24)

        authorLabel.font = .systemFont(ofSize: 14)

        contentLabel.numberOfLines = 0
        contentLabel.font = .systemFont(ofSize: 16)

        imgView.contentMode = .scaleAspectFill
        imgView.clipsToBounds = true
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),

            imgView.topAnchor.constraint(equalTo: contentView.topAnchor),
            imgView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            imgView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            imgView.heightAnchor.constraint(equalToConstant: 250),

            titleLabel.topAnchor.constraint(equalTo: imgView.bottomAnchor, constant: 16),
            titleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            titleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),

            authorLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8),
            authorLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            authorLabel.trailingAnchor.constraint(equalTo: titleLabel.trailingAnchor),

            contentLabel.topAnchor.constraint(equalTo: authorLabel.bottomAnchor, constant: 20),
            contentLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            contentLabel.trailingAnchor.constraint(equalTo: titleLabel.trailingAnchor),
            
            readMoreBtn.topAnchor.constraint(equalTo: contentLabel.bottomAnchor,constant: 24),
            readMoreBtn.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            readMoreBtn.bottomAnchor.constraint(equalTo: contentView.bottomAnchor,constant: -24)
        ])
    }
}

//MARK: Data Distribution
extension NewsDetailViewController {
    private func populateData() {
        titleLabel.text = viewModel.title
        authorLabel.text = viewModel.author
        contentLabel.text = viewModel.content
        
        loadImage()
    }
    
    private func loadImage() {
        guard let url = viewModel.imageURL else {
            return
        }
        
        URLSession.shared.dataTask(with: url) { [weak self] data,_,_ in
            guard let data else {
                return
            }
            DispatchQueue.main.async {
                self?.imgView.image = UIImage(data: data)
            }
        }.resume()
    }
}

//MARK: WebView Handler
extension NewsDetailViewController {
    @objc
    private func readMoreTapped() {
        guard let url = viewModel.articleURL else {
            return
        }
        let safariVC = SFSafariViewController(url: url)
        present(safariVC,animated: true)
    }
}
