//
//  PokemonDetailsController.swift
//  PokemonViewer
//
//  Created by Alex Lukashuk on 26.09.2025.
//

import Foundation
import UIKit
import SnapKit

final class PokemonDetailsController: Controller<PokemonDetailsControllerViewModel> {
    
    // MARK: Types
    // MARK: Typealias
    
    // -
    
    // MARK: Properties
    // MARK: Callbacks
    
    // -
    
    // MARK: BarButtonItems
    
    // private lazy var favoritesBarButtonItem: UIBarButtonItem = UIBarButtonItem(
    //     customView: FavoritesBarButtonView(
    //         viewModel: FavoritesBarButtonViewModel()
    //     ).apply {
    //         $0.onTapAction = { [unowned self] in
    //             _ = self
    //         }
    //     }
    // )
    
    // MARK: Views
    
    private lazy var tableView = UITableView().apply {
        $0.backgroundColor = .clear
        $0.separatorStyle = .none
        $0.contentInset = .zero
    }
    
    // MARK: Methods
    // MARK: Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        viewModel.fetchData()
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
    }
    
    // MARK: Hierarchy
    
    private func attachTableView() {
        rootView.addSubview(tableView)
        
        tableView.snp.makeConstraints {
            $0.edges.equalToSuperview()
        }
    }
    
    // MARK: Configuration
    
    private func configureRootView() {
        rootView.backgroundColor = UIColor.black
    }
    
    private func configureNavigationBar() {
        navigationItem.rightBarButtonItems = [
            // favoritesBarButtonItem
        ]
    }
    
    // MARK: Handling
    
    // -
    
    // MARK: Actions
    
    @objc
    private func prepareToSubmit() {
        // -
    }
}
