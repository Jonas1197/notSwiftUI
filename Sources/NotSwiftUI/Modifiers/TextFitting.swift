//
//  TextFitting.swift
//  
//

import UIKit

/// A view that fits its text through a label: UILabel and UIButton.
@MainActor public protocol TextFitting: UntypedModifiers {
    /// The label that shows the text.
    var fittingLabel: UILabel? { get }
}

extension UILabel: TextFitting {
    public var fittingLabel: UILabel? { self }
}

extension UIButton: TextFitting {
    public var fittingLabel: UILabel? { titleLabel }
}


//MARK: - Modifiers
extension TextFitting {
    
    /**
     Sets how the text is wrapped or truncated.
     - Parameter mode: The desired specified break mode.
     */
    @discardableResult public func setLinebreakMode(_ mode: NSLineBreakMode) -> Self {
        fittingLabel?.lineBreakMode = mode
        return self
    }
    
    /**
     Determines whether the font shrinks to fit the text into the width. The default value is true.
     - Parameter adjusted: The desired boolean value of the set property.
     */
    @discardableResult public func adjustedFontSizeToFitWidth(_ adjusted: Bool = true) -> Self {
        fittingLabel?.adjustsFontSizeToFitWidth = adjusted
        return self
    }
}
