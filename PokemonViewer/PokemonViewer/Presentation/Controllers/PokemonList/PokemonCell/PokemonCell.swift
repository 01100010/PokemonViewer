//
//  PokemonCell.swift
//  PokemonViewer
//
//  Created by Alex Lukashuk on 26.09.2025.
//

import UIKit

final class PokemonCell: UITableViewCell {
    
    // MARK: Properties
    // MARK: Views
    
    private lazy var pokemonImageView = UIImageView().apply {
        $0.backgroundColor = .white.withAlphaComponent(0.1)
        $0.contentMode = .scaleAspectFill
        $0.layer.cornerRadius = 8
        $0.layer.masksToBounds = true
    }
    
    private lazy var pokemonImageActivity = UIActivityIndicatorView(style: .medium).apply {
        $0.color = .white
        $0.hidesWhenStopped = true
    }
    
    private lazy var pokemonLabel = UILabel().apply {
        $0.textColor = UIColor.Label.primary
        $0.font = .systemFont(ofSize: 17, weight: .medium)
    }
    
    // MARK: DataTask
    
    var imageDataTask: URLSessionDataTask?
    
    // MARK: Init

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        
        backgroundColor = .clear
        contentView.backgroundColor = .clear
        
        contentView.addSubview(pokemonImageView)
        contentView.addSubview(pokemonImageActivity)
        contentView.addSubview(pokemonLabel)
        
        pokemonImageView.translatesAutoresizingMaskIntoConstraints = false
        pokemonImageActivity.translatesAutoresizingMaskIntoConstraints = false
        pokemonLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            pokemonImageView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            pokemonImageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            pokemonImageView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),
            pokemonImageView.widthAnchor.constraint(equalToConstant: 60),
            pokemonImageView.heightAnchor.constraint(equalToConstant: 60)
        ])
        
        NSLayoutConstraint.activate([
            pokemonImageActivity.centerXAnchor.constraint(equalTo: pokemonImageView.centerXAnchor),
            pokemonImageActivity.centerYAnchor.constraint(equalTo: pokemonImageView.centerYAnchor)
        ])
        
        NSLayoutConstraint.activate([
            pokemonLabel.centerYAnchor.constraint(equalTo: pokemonImageView.centerYAnchor),
            pokemonLabel.leadingAnchor.constraint(equalTo: pokemonImageView.trailingAnchor, constant: 16),
            pokemonLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16)
        ])
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: Methods
    // MARK: Lifecycle
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        pokemonImageView.image = nil
        pokemonLabel.text = nil
        imageDataTask?.cancel()
    }
    
    // MARK: Configure
    
    func configure(with pokemon: Pokemon) {
        pokemonLabel.text = pokemon.name.capitalized
        
        if let pokemonImage = ImagesCache.shared.image(by: pokemon) {
            pokemonImageView.image = pokemonImage
        } else {
            guard let imageURL = URL(string: pokemon.imageURLString) else {
                return
            }
            
            pokemonImageActivity.startAnimating()
            imageDataTask = URLSession.shared.dataTask(with: imageURL) { [weak self] data, _, error in
                DispatchQueue.main.async {
                    self?.pokemonImageActivity.stopAnimating()
                    
                    if let data = data, let image = UIImage(data: data) {
                        
                        print("Success Fetch New Image")
                        
                        ImagesCache.shared.append(pokemon, image: image)
                        self?.pokemonImageView.image = image
                    }
                }
            }
            imageDataTask?.resume()
        }
    }
}
