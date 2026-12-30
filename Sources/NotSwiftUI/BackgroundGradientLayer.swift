//
//  BackgroundGradientLayer.swift
//  
//

import UIKit

/// The layer behind `setGradientBackground(topColor:bottomColor:)`. Layers don't resize with their superlayer on iOS, so this one observes it and keeps filling it.
final class BackgroundGradientLayer: CAGradientLayer {
    
    private var boundsObservation: NSKeyValueObservation?
    
    func fill(_ host: CALayer) {
        host.insertSublayer(self, at: 0)
        
        boundsObservation = host.observe(\.bounds, options: .initial) { host, _ in
            CATransaction.begin()
            CATransaction.setDisableActions(true)
            host.sublayers?.first { $0 is BackgroundGradientLayer }?.frame = host.bounds
            CATransaction.commit()
        }
    }
}
