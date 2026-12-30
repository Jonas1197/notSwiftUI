//
//  SingleViewModifiers.swift
//  
//
//  Modifiers that only make sense for one kind of view.
//

import UIKit

extension UILabel {
    
    /**
     Sets the number of maximum lines to be rendered.
     */
    @discardableResult public func setNumberOfLines(_ numberOfLines: Int) -> Self {
        self.numberOfLines = numberOfLines
        return self
    }
}


extension UISwitch {
    
    /**
     Sets the title of the switch.
     - Parameter text: The text to be set.
     */
    @discardableResult public func setText(_ text: String) -> Self {
        title = text
        return self
    }
}


extension UIButton {
    
    /**
     Sets the title color of the button.
     - Parameter color: The color of the button's label.
     */
    @discardableResult public func titleColor(_ color: UIColor) -> Self {
        setTitleColor(color, for: .normal)
        return self
    }
    
    /**
     Sets the padding around the content, and between the image and the title.
     */
    @discardableResult public func setInsets(
        forContentPadding contentPadding: UIEdgeInsets,
        imageTitlePadding: CGFloat
    ) -> Self {
        contentEdgeInsets = UIEdgeInsets(
            top: contentPadding.top,
            left: contentPadding.left,
            bottom: contentPadding.bottom,
            right: contentPadding.right + imageTitlePadding
        )
        
        titleEdgeInsets = UIEdgeInsets(
            top: 0,
            left: imageTitlePadding,
            bottom: 0,
            right: -imageTitlePadding
        )
        
        return self
    }
}


extension UITextField {
    
    /**
     Sets the placeholder.
     - Parameter placeholder: The placeholder text to be presented.
     */
    @discardableResult public func setPlaceholder(_ placeholder: String) -> Self {
        self.placeholder = placeholder
        return self
    }
    
    /**
     Retrieve the placeholder text.
     */
    public func getPlaceholder() -> String? {
        placeholder
    }
    
    /**
     Sets an attributed placeholder.
     - Parameter string: The attributed text to be displayed.
     - Parameter attributes: The attributes to be applied to the displayed text.
     */
    @discardableResult public func attributedPlaceholder(
        _ string: String,
        attributes: [NSAttributedString.Key : Any]?
    ) -> Self {
        attributedPlaceholder = NSAttributedString(string: string, attributes: attributes)
        return self
    }
    
    /**
     A Boolean value that indicates whether the text object disables text copying and, in some cases, hides the text that the user enters (this is true by default).
     - Parameter secure: A boolean indicating whether secure text entry is active or not.
     */
    @discardableResult public func setSecureTextEntry(_ secure: Bool = true) -> Self {
        isSecureTextEntry = secure
        return self
    }
}
