//
//  ImageDisplaying.swift
//  
//

import UIKit

/// A view that shows an image: UIImageView and UIButton.
@MainActor public protocol ImageDisplaying: UntypedModifiers {
    var image: UIImage? { get set }
}

extension UIImageView: ImageDisplaying { }

extension UIButton: ImageDisplaying {
    public var image: UIImage? {
        get { image(for: .normal) }
        set { setImage(newValue, for: .normal) }
    }
}


//MARK: - Modifiers
extension ImageDisplaying {
    
    /**
     Sets an image for a given image object.
     - Parameter image: The UIImage object provided.
     */
    @discardableResult public func setImage(image: UIImage?) -> Self {
        self.image = image
        return self
    }
    
    /**
     Sets an image for a given image name.
     - Parameter imageName: The name of the desired image.
     */
    @discardableResult public func setImage(imageName: String) -> Self {
        setImage(image: UIImage(named: imageName))
    }
    
    /**
     Sets an SFSymbol as the image.
     - Parameter symbolName: The SFSymbol's name as appears in the SFSymbols application.
     - Parameter pointSize: The desired point size of the rendered image.
     - Parameter contentMode: The content mode of the rendered image.
     - Parameter weight: The weight of the rendered image.
     - Parameter scale: The scale of the rendered image.
     - Parameter tintColor: The color with which the image is rendered.
     */
    @discardableResult public func setSymbol(
        symbolName: String,
        pointSize: CGFloat,
        contentMode: UIImageView.ContentMode,
        weight: UIImage.SymbolWeight,
        scale: UIImage.SymbolScale,
        tintColor: UIColor
    ) -> Self {
        let configuration = UIImage.SymbolConfiguration(pointSize: pointSize, weight: weight, scale: scale)
        self.image = UIImage(systemName: symbolName, withConfiguration: configuration)
        self.tintColor = tintColor
        self.contentMode = contentMode
        return self
    }
}
