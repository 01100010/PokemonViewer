//
//  PokemonListControllerViewModel.swift
//  PokemonViewer
//
//  Created by Alex Lukashuk on 26.09.2025.
//

import Foundation
import UIKit

final class PokemonListControllerViewModel: ControllerViewModel {
    
    // MARK: Types
    // MARK: Typealias
    
    // -
    
    // MARK: Properties
    // MARK: Callbacks
    
    var isLoading: BoolClosure?
    var onPokemonsChanged: EmptyClosure?
    var onError: ErrorClosure?
    
    // MARK: Content
    
    var pokemons: [Pokemon] = [] {
        didSet {
            onPokemonsChanged?()
        }
    }
    
    // MARK: CurrentOffset
    
    var currentOffset: Int = 0
    
    // MARK: Services
    
    private lazy var pokemonService: PokemonsService = PokemonsServiceImpl()
    
    // MARK: Resources
    
    // -
    
    // MARK: Methods
    // MARK: Networking
    
    func fetchInitialData() {
        currentOffset = 0
        fetchData(offset: currentOffset, limit: 20)
    }
    
    func fetchNextBatchOfData() {
        currentOffset += 20
        fetchData(offset: currentOffset, limit: 20)
    }
    
    private func fetchData(offset: Int, limit: Int) {
        isLoading?(true)
        currentOffset = offset
        
        Task { @MainActor in
            defer {
                isLoading?(false)
            }
            
            do {
                let chunk = try await pokemonService.fetchPokemons(offset: offset, limit: 20)
                
                if offset == 0 {
                    self.pokemons = chunk
                } else {
                    self.pokemons += chunk
                }
            } catch {
                self.onError?(error)
            }
        }
    }
}
