//
//  ViewController.swift
//  NewsApp
//
//  Created by Dimas Syuhada on 12/06/26.
//

import UIKit

class ViewController: UIViewController {
    
    private let viewModel = NewsListViewModel()
    
    private lazy var categoryCollectionView: UICollectionView = {

        let layout = UICollectionViewFlowLayout()

        layout.scrollDirection = .horizontal
        layout.minimumInteritemSpacing = 8
        layout.minimumLineSpacing = 8

        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.backgroundColor = .clear
        collectionView.delegate = self
        collectionView.dataSource = self

        collectionView.translatesAutoresizingMaskIntoConstraints = false

        return collectionView
    }()
    
    private let tableView: UITableView = {
        let tableView = UITableView()
        tableView.translatesAutoresizingMaskIntoConstraints = false
        return tableView
    }()
    
    private let loadingIndicator: UIActivityIndicatorView = {
        let indicator = UIActivityIndicatorView( style: .large)
        indicator.hidesWhenStopped = true
        indicator.translatesAutoresizingMaskIntoConstraints = false
        return indicator
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "News App"
        
        setupView()
        setupTableView()
        setupCollectionView()
        bindViewModel()
        
        viewModel.loadInitialData()
    }

}

//MARK: Setup View
extension ViewController {
    private func setupView() {
        title = "News"
        view.backgroundColor = .systemBackground
        view.addSubview(categoryCollectionView)
        view.addSubview(tableView)
        view.addSubview(loadingIndicator)
        
        NSLayoutConstraint.activate([
            categoryCollectionView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor,constant: 12),
            categoryCollectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor,constant: 16),
            categoryCollectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor,constant: -16),
            categoryCollectionView.heightAnchor.constraint(equalToConstant: 50),
            tableView.topAnchor.constraint(equalTo: categoryCollectionView.bottomAnchor,constant: 12),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            loadingIndicator.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            loadingIndicator.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }
    
    func setupTableView() {
        tableView.delegate = self
        tableView.dataSource = self
        
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 320

        tableView.register(NewsCell.self, forCellReuseIdentifier: NewsCell.identifier)
    }
    
    func setupCollectionView() {
        categoryCollectionView.register(CategoryCell.self,forCellWithReuseIdentifier:CategoryCell.identifier)
    }
    
    func bindViewModel() {
        viewModel.onLoadingStateChange = { [weak self] isLoading in
            guard let self else { return }
            if isLoading {
                self.loadingIndicator.startAnimating()
            } else {
                self.loadingIndicator.stopAnimating()
            }
        }

        viewModel.onArticlesUpdated = { [weak self] in
            self?.tableView.reloadData()
            self?.categoryCollectionView.reloadData()
        }

        viewModel.onError = { [weak self] message in
            self?.showErrorAlert(
                message: message
            )
        }
    }
    
    func showErrorAlert(message: String) {
        let alert = UIAlertController(title: "Error",message: message,preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK",style: .default))
        present(alert,animated: true)
    }
}

//MARK: TableView
extension ViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView,numberOfRowsInSection section: Int) -> Int {
        viewModel.numberOfArticles()
    }

    func tableView(_ tableView: UITableView,cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: NewsCell.identifier, for: indexPath) as? NewsCell else {
            return UITableViewCell()
        }
        let article = viewModel.article(at: indexPath.row)
        cell.configure(with: article)

        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let article = viewModel.article(at: indexPath.row)
        let detailViewModel = NewsDetailViewModel(article: article)
        let detailVC = NewsDetailViewController(viewModel: detailViewModel)
        navigationController?.pushViewController(detailVC,animated: true)
    }
    
}

//MARK: CollectionView
extension ViewController: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView,  numberOfItemsInSection section: Int) -> Int {
        viewModel.numberOfCategories()
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: CategoryCell.identifier, for: indexPath) as? CategoryCell
        else {
            return UICollectionViewCell()
        }
        let category = viewModel.category(at: indexPath.item)
        let isSelected = viewModel.isSelectedCategory(at: indexPath.item)
        cell.configure(with: category,isSelected: isSelected)

        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        viewModel.selectCategory(at: indexPath.item)
        collectionView.reloadData()
    }
    
    func collectionView(_ collectionView: UICollectionView,layout collectionViewLayout: UICollectionViewLayout,sizeForItemAt indexPath: IndexPath) -> CGSize {
        let category = viewModel.category(at: indexPath.item)
        let width = category.title.size(withAttributes:[.font: UIFont.systemFont(ofSize: 14,weight: .medium)]).width + 32

        return CGSize(width: width,height: 36)
    }
    
}

