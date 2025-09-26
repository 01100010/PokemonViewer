//
//  Controller.swift
//  PokemonViewer
//
//  Created by Alex Lukashuk on 26.09.2025.
//

import Foundation
import UIKit

class Controller<ViewModel: ControllerViewModel>: UIViewController {
    
    // MARK: Properties
    // MARK: Callbacks
    
    var onMovingFromParent: EmptyClosure?
    
    // MARK: View
    
    private(set) lazy var rootView = UIView().apply {
        $0.backgroundColor = .white
    }
    
    // MARK: ViewModel
    
    let viewModel: ViewModel
    
    // MARK: Deinit
    
    deinit {}
    
    // MARK: Init
    
    init(viewModel: ViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: Methods
    // MARK: LoadView
    
    override func loadView() {
        self.view = rootView
    }
    
    // MARK: Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        configureView()
        configureViewModel()
    }
    
    // MARK: View
    // MARK: Configuration
    
    func configureView() {}
    func configureViewModel() { viewModel.configure() }
    
}
