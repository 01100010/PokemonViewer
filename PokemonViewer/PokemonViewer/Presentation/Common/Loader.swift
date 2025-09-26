//
//  Loader.swift
//  PokemonViewer
//
//  Created by Alex Lukashuk on 26.09.2025.
//

import UIKit

final class Loader {
    
    // MARK: Properties
    // MARK: Views
    
    private var overlayView: UIView?
    private var activityIndicator: UIActivityIndicatorView?
    
    // MARK: Shared
    
    static let shared = Loader()
    
    // MARK: Init
    
    private init() {}
    
    // MARK: Methods
    // MARK: Appearance
    
    func show() {
        guard let window = UIApplication.shared.connectedScenes
            .compactMap({ $0 as? UIWindowScene })
            .flatMap({ $0.windows })
            .first(where: { $0.isKeyWindow })
        else {
            return
        }
        
        guard overlayView == nil else { return }
        
        let overlay = UIView(frame: window.bounds).apply {
            $0.backgroundColor = UIColor.black.withAlphaComponent(0.4)
        }
        
        let indicator = UIActivityIndicatorView(style: .large).apply {
            $0.color = .white
            $0.center = overlay.center
            $0.startAnimating()
        }
        
        overlay.addSubview(indicator)
        window.addSubview(overlay)
        
        overlayView = overlay
        activityIndicator = indicator
    }
    
    func hide() {
        activityIndicator?.stopAnimating()
        overlayView?.removeFromSuperview()
        overlayView = nil
        activityIndicator = nil
    }
}

