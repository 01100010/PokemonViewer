//
//  ImagesCache.swift
//  PokemonViewer
//
//  Created by Alex Lukashuk on 26.09.2025.
//

import Foundation
import UIKit

final class ImagesCache {
    
    // MARK: Types
    // MARK: TimestampImage
    
    struct TimestampImage: Hashable {
        let image: UIImage
        let timestamp: Date
    }
    
    // MARK: Properties
    // MARK: Shared
    
    static let shared = ImagesCache()
    
    // MARK: Cache
    
    var cache: [Pokemon: TimestampImage] = [:]
    
    // MARK: Initializer
    
    private init() {}

    // MARK: Methods
    // MARK: Public
    
    func append(_ pokemon: Pokemon, image: UIImage) {
        if cache.count < 20 {
            cache[pokemon] = TimestampImage(image: image, timestamp: .now)
        } else {
            if let oldest = cache.min(by: { $0.value.timestamp < $1.value.timestamp })?.key {
                print("Remove Pokemon Image: \(oldest.name)")
                cache.removeValue(forKey: oldest)
            }
            
            cache[pokemon] = TimestampImage(image: image, timestamp: .now)
        }
    }
    
    func image(by pokemon: Pokemon) -> UIImage? {
        cache[pokemon]?.image
    }
}
