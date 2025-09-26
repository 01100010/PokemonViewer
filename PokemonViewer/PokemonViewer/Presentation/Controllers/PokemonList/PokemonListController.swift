//
//  PokemonListController.swift
//  PokemonViewer
//
//  Created by Alex Lukashuk on 26.09.2025.
//

import Foundation
import UIKit
import SnapKit

final class PokemonListController: Controller<PokemonListControllerViewModel> {
    
    // MARK: Types
    // MARK: Typealias
    
    // -
    
    // MARK: Properties
    // MARK: Callbacks
    
    
    
    // MARK: BarButtonItems
    
    private lazy var favoritesBarButtonItem: UIBarButtonItem = UIBarButtonItem(
        customView: badgeView
    )
    
    // MARK: BadgeView
    
    private lazy var badgeView = FavoritesBadgeView().apply {
        $0.onTapAction = { [unowned self] in
            _ = self
        }
    }
    
    // MARK: Views
    
    private lazy var tableView = UITableView().apply {
        $0.contentInset = .init(top: 16, left: 0, bottom: 16, right: 0)
        $0.backgroundColor = .clear
        $0.separatorStyle = .none
        $0.allowsSelection = false
        $0.delegate = self
        $0.dataSource = self
        $0.register(PokemonCell.self, forCellReuseIdentifier: "PokemonCell")
        $0.refreshControl = UIRefreshControl().apply {
            $0.tintColor = .white
            $0.addTarget(self, action: #selector(pullToRefreshAction), for: .valueChanged)
        }
    }
    
    // MARK: Methods
    // MARK: Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        viewModel.fetchInitialData()
    }
    
    // MARK: Override
    
    override func configureView() {
        super.configureView()
        
        attachTableView()
        
        configureRootView()
        configureNavigationBar()
    }
    
    override func configureViewModel() {
        super.configureViewModel()
        
        viewModel.isLoading = { isLoading in
            isLoading ? Loader.shared.show() : Loader.shared.hide()
        }
        
        viewModel.onPokemonsChanged = { [weak self] in
            self?.tableView.reloadData()
            self?.tableView.refreshControl?.endRefreshing()
        }
        
        viewModel.onError = { [weak self] error in
            _ = self // Handle Errors
        }
    }
    
    // MARK: Hierarchy
    
    private func attachTableView() {
        rootView.addSubview(tableView)
        tableView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: rootView.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: rootView.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: rootView.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: rootView.bottomAnchor)
        ])
    }
    
    // MARK: Configuration
    
    private func configureRootView() {
        rootView.backgroundColor = UIColor.black
    }
    
    private func configureNavigationBar() {
        navigationItem.title = "Pokémons List"
        navigationItem.rightBarButtonItems = [
            favoritesBarButtonItem
        ]
    }
    
    // MARK: Handling
    
    // -
    
    // MARK: Actions
    
    @objc
    private func pullToRefreshAction() {
        viewModel.fetchInitialData()
    }
}

extension PokemonListController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.pokemons.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "PokemonCell", for: indexPath) as? PokemonCell else {
            fatalError()
        }

        let pokemon = viewModel.pokemons[indexPath.row]
        cell.configure(with: pokemon)
        return cell
    }
    
    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        if viewModel.pokemons.count - indexPath.row <= 4 {
            self.viewModel.fetchNextBatchOfData()
        }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        // navigation to pokemon details
    }
}
