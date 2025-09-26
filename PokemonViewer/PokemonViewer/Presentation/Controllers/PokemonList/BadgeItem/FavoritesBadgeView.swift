//
//  FavoritesBadgeView.swift
//  PokemonViewer
//
//  Created by Alex Lukashuk on 26.09.2025.
//

import UIKit

final class FavoritesBadgeView: UIView {
    
    // MARK: Types
    // MARK: State
    
    enum State {
        case empty
        case badge(Int)
    }
    
    // MARK: Callbacks
    
    var onTapAction: EmptyClosure?
    
    // MARK: Observers
    
    var state: State = .empty {
        didSet {
            updateBadgeLabelValue()
        }
    }
    
    // MARK: Views
    
    private let favoritesButton = UIButton(configuration: .plain()).apply {
        $0.tintColor = .white
        $0.setImage(UIImage(systemName: "star.fill"), for: .normal)
        $0.addTarget(target, action: #selector(onFavoriteButton), for: .touchUpInside)
    }
    
    private lazy var badgeContainer = UIView().apply {
        $0.backgroundColor = .systemRed
        $0.layer.cornerRadius = 8
        $0.layer.masksToBounds = true
        $0.alpha = 0
    }
    
    private lazy var badgeLabel = UILabel().apply {
        $0.text = "0"
        $0.textColor = .white
        $0.textAlignment = .center
        $0.font = .systemFont(ofSize: 12, weight: .bold)
    }
    
    // MARK: Init
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        addSubview(favoritesButton)
        addSubview(badgeContainer)
        badgeContainer.addSubview(badgeLabel)
        
        favoritesButton.translatesAutoresizingMaskIntoConstraints = false
        badgeContainer.translatesAutoresizingMaskIntoConstraints = false
        badgeLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            favoritesButton.topAnchor.constraint(equalTo: topAnchor),
            favoritesButton.leadingAnchor.constraint(equalTo: leadingAnchor),
            favoritesButton.bottomAnchor.constraint(equalTo: bottomAnchor),
            favoritesButton.trailingAnchor.constraint(equalTo: trailingAnchor),
        ])
        
        NSLayoutConstraint.activate([
            badgeContainer.widthAnchor.constraint(equalToConstant: 16),
            badgeContainer.heightAnchor.constraint(equalToConstant: 16),
            badgeContainer.topAnchor.constraint(equalTo: topAnchor, constant: -5),
            badgeContainer.trailingAnchor.constraint(equalTo: trailingAnchor, constant: 5),
        ])
        
        NSLayoutConstraint.activate([
            badgeLabel.centerXAnchor.constraint(equalTo: badgeContainer.centerXAnchor),
            badgeLabel.centerYAnchor.constraint(equalTo: badgeContainer.centerYAnchor),
            badgeLabel.leadingAnchor.constraint(equalTo: badgeContainer.leadingAnchor, constant: 4),
            badgeLabel.trailingAnchor.constraint(equalTo: badgeContainer.trailingAnchor, constant: -4)
        ])
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: Appearance
    
    private func updateBadgeLabelValue() {
        switch state {
        case .empty:
            badgeLabel.text = ""
            
            UIView.animate(withDuration: 0.2) {
                self.badgeContainer.alpha = 0
            }
        case .badge(let value):
            badgeLabel.text = "\(value)"
            
            UIView.animate(withDuration: 0.2) {
                self.badgeContainer.alpha = 1.0
            }
        }
    }
    
    // MARK: Actions
    
    @objc
    private func onFavoriteButton() {
        onTapAction?()
    }
}
