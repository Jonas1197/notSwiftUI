//
//  UntypedModifiers.swift
//  
//

import UIKit

/// Fallbacks for code that only knows it has a `UIView`. They look up the typed modifier at runtime and do nothing if the view has none.
///
/// These live on a protocol, not on `UIView` itself, so that Swift always prefers the typed version when the view's type is known.
@MainActor public protocol UntypedModifiers: UIView { }

extension UIView: UntypedModifiers { }


//MARK: - Text
extension UntypedModifiers {
    
    @available(*, deprecated, message: "Use the concrete view type, such as UILabel. This does nothing on views that do not support it.")
    @discardableResult public func setText(_ text: String) -> Self {
        (self as? any TextDisplaying)?.setText(text)
        (self as? UISwitch)?.setText(text)
        return self
    }
    
    @available(*, deprecated, message: "Use the concrete view type, such as UILabel. This does nothing on views that do not support it.")
    public func getText() -> String? {
        (self as? any TextDisplaying)?.getText()
    }
    
    @available(*, deprecated, message: "Use the concrete view type, such as UILabel. This does nothing on views that do not support it.")
    @discardableResult public func coloredText(_ color: UIColor) -> Self {
        (self as? any TextDisplaying)?.coloredText(color)
        return self
    }
    
    @available(*, deprecated, message: "Use the concrete view type, such as UILabel. This does nothing on views that do not support it.")
    @discardableResult public func setTextAlignment(_ alignment: NSTextAlignment) -> Self {
        (self as? any TextDisplaying)?.setTextAlignment(alignment)
        return self
    }
    
    @available(*, deprecated, message: "Use the concrete view type, such as UILabel. This does nothing on views that do not support it.")
    @discardableResult public func fonted(_ font: UIFont) -> Self {
        (self as? any TextDisplaying)?.fonted(font)
        return self
    }
    
    @available(*, deprecated, message: "Use the concrete view type, such as UILabel. This does nothing on views that do not support it.")
    @discardableResult public func fonted(
        ofType type: FontType,
        size: CGFloat,
        weight: UIFont.Weight = .regular
    ) -> Self {
        (self as? any TextDisplaying)?.fonted(ofType: type, size: size, weight: weight)
        return self
    }
    
    @available(*, deprecated, message: "Use the concrete view type, such as UILabel. This does nothing on views that do not support it.")
    @discardableResult public func setSystemFont(with size: CGFloat) -> Self {
        (self as? any TextDisplaying)?.setSystemFont(with: size)
        return self
    }
    
    @available(*, deprecated, message: "Use the concrete view type, such as UILabel. This does nothing on views that do not support it.")
    @discardableResult public func underlined(text: String, tintColor: UIColor? = nil) -> Self {
        (self as? any TextDisplaying)?.underlined(text: text, tintColor: tintColor)
        return self
    }
    
    @available(*, deprecated, message: "Use the concrete view type, such as UILabel. This does nothing on views that do not support it.")
    @discardableResult public func setLinebreakMode(_ mode: NSLineBreakMode) -> Self {
        (self as? any TextFitting)?.setLinebreakMode(mode)
        return self
    }
    
    /// For a UITextView this turns on Dynamic Type instead, as text views can't shrink their font to fit.
    @available(*, deprecated, message: "Use the concrete view type, such as UILabel. This does nothing on views that do not support it.")
    @discardableResult public func adjustedFontSizeToFitWidth(_ adjusted: Bool = true) -> Self {
        (self as? any TextFitting)?.adjustedFontSizeToFitWidth(adjusted)
        (self as? UITextView)?.adjustsFontForContentSizeCategory = adjusted
        return self
    }
    
    @available(*, deprecated, message: "Use the concrete view type, such as UILabel. This does nothing on views that do not support it.")
    @discardableResult public func setNumberOfLines(_ numberOfLines: Int) -> Self {
        (self as? UILabel)?.setNumberOfLines(numberOfLines)
        return self
    }
}


//MARK: - Text input
extension UntypedModifiers {
    
    @available(*, deprecated, message: "Use the concrete view type, such as UILabel. This does nothing on views that do not support it.")
    @discardableResult public func setKeyboardType(_ type: UIKeyboardType) -> Self {
        (self as? any TextEditing)?.setKeyboardType(type)
        return self
    }
    
    @available(*, deprecated, message: "Use the concrete view type, such as UILabel. This does nothing on views that do not support it.")
    @discardableResult public func correctsEnteredText(_ corrects: Bool = true) -> Self {
        (self as? any TextEditing)?.correctsEnteredText(corrects)
        return self
    }
    
    @available(*, deprecated, message: "Use the concrete view type, such as UILabel. This does nothing on views that do not support it.")
    @discardableResult public func autoCapitilized(_ type: UITextAutocapitalizationType = .sentences) -> Self {
        (self as? any TextEditing)?.autoCapitilized(type)
        return self
    }
    
    @available(*, deprecated, message: "Use the concrete view type, such as UILabel. This does nothing on views that do not support it.")
    @discardableResult public func setPlaceholder(_ placeholder: String) -> Self {
        (self as? UITextField)?.setPlaceholder(placeholder)
        return self
    }
    
    @available(*, deprecated, message: "Use the concrete view type, such as UILabel. This does nothing on views that do not support it.")
    public func getPlaceholder() -> String? {
        (self as? UITextField)?.getPlaceholder()
    }
    
    @available(*, deprecated, message: "Use the concrete view type, such as UILabel. This does nothing on views that do not support it.")
    @discardableResult public func attributedPlaceholder(
        _ string: String,
        attributes: [NSAttributedString.Key : Any]?
    ) -> Self {
        (self as? UITextField)?.attributedPlaceholder(string, attributes: attributes)
        return self
    }
    
    @available(*, deprecated, message: "Use the concrete view type, such as UILabel. This does nothing on views that do not support it.")
    @discardableResult public func setSecureTextEntry(_ secure: Bool = true) -> Self {
        (self as? UITextField)?.setSecureTextEntry(secure)
        return self
    }
}


//MARK: - Images & buttons
extension UntypedModifiers {
    
    @available(*, deprecated, message: "Use the concrete view type, such as UILabel. This does nothing on views that do not support it.")
    @discardableResult public func setImage(image: UIImage?) -> Self {
        (self as? any ImageDisplaying)?.setImage(image: image)
        return self
    }
    
    @available(*, deprecated, message: "Use the concrete view type, such as UILabel. This does nothing on views that do not support it.")
    @discardableResult public func setImage(imageName: String) -> Self {
        (self as? any ImageDisplaying)?.setImage(imageName: imageName)
        return self
    }
    
    @available(*, deprecated, message: "Use the concrete view type, such as UILabel. This does nothing on views that do not support it.")
    @discardableResult public func setSymbol(
        symbolName: String,
        pointSize: CGFloat,
        contentMode: UIImageView.ContentMode,
        weight: UIImage.SymbolWeight,
        scale: UIImage.SymbolScale,
        tintColor: UIColor
    ) -> Self {
        (self as? any ImageDisplaying)?.setSymbol(
            symbolName: symbolName,
            pointSize: pointSize,
            contentMode: contentMode,
            weight: weight,
            scale: scale,
            tintColor: tintColor
        )
        return self
    }
    
    @available(*, deprecated, message: "Use the concrete view type, such as UILabel. This does nothing on views that do not support it.")
    @discardableResult public func titleColor(_ color: UIColor) -> Self {
        (self as? UIButton)?.titleColor(color)
        return self
    }
    
    @available(*, deprecated, message: "Use the concrete view type, such as UILabel. This does nothing on views that do not support it.")
    @discardableResult public func setInsets(
        forContentPadding contentPadding: UIEdgeInsets,
        imageTitlePadding: CGFloat
    ) -> Self {
        (self as? UIButton)?.setInsets(forContentPadding: contentPadding, imageTitlePadding: imageTitlePadding)
        return self
    }
}
