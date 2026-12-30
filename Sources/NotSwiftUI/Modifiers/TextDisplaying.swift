//
//  TextDisplaying.swift
//  
//

import UIKit

/// A view that shows text: UILabel, UIButton, UITextField and UITextView. Adopt it in your own views to get the same modifiers.
@MainActor public protocol TextDisplaying: UntypedModifiers {
    var displayedText: String? { get set }
    var displayedAttributedText: NSAttributedString? { get set }
    var displayedFont: UIFont? { get set }
    var displayedColor: UIColor? { get set }
    var textAlignment: NSTextAlignment { get set }
    
    /// The color `underlined(text:tintColor:)` uses when none is given. Defaults to the text color.
    var defaultUnderlineColor: UIColor? { get }
}

extension TextDisplaying {
    public var defaultUnderlineColor: UIColor? { displayedColor }
}


//MARK: - Conformances
extension UILabel: TextDisplaying {
    public var displayedText: String? {
        get { text }
        set { text = newValue }
    }
    
    public var displayedAttributedText: NSAttributedString? {
        get { attributedText }
        set { attributedText = newValue }
    }
    
    public var displayedFont: UIFont? {
        get { font }
        set { font = newValue }
    }
    
    public var displayedColor: UIColor? {
        get { textColor }
        set { textColor = newValue }
    }
}

extension UITextField: TextDisplaying {
    public var displayedText: String? {
        get { text }
        set { text = newValue }
    }
    
    public var displayedAttributedText: NSAttributedString? {
        get { attributedText }
        set { attributedText = newValue }
    }
    
    public var displayedFont: UIFont? {
        get { font }
        set { font = newValue }
    }
    
    public var displayedColor: UIColor? {
        get { textColor }
        set { textColor = newValue }
    }
}

extension UITextView: TextDisplaying {
    public var displayedText: String? {
        get { text }
        set { text = newValue }
    }
    
    public var displayedAttributedText: NSAttributedString? {
        get { attributedText }
        set { attributedText = newValue }
    }
    
    public var displayedFont: UIFont? {
        get { font }
        set { font = newValue }
    }
    
    public var displayedColor: UIColor? {
        get { textColor }
        set { textColor = newValue }
    }
}

extension UIButton: TextDisplaying {
    public var displayedText: String? {
        get { titleLabel?.text }
        set { setTitle(newValue, for: .normal) }
    }
    
    public var displayedAttributedText: NSAttributedString? {
        get { attributedTitle(for: .normal) }
        set { setAttributedTitle(newValue, for: .normal) }
    }
    
    public var displayedFont: UIFont? {
        get { titleLabel?.font }
        set { titleLabel?.font = newValue }
    }
    
    public var displayedColor: UIColor? {
        get { titleColor(for: .normal) }
        set { setTitleColor(newValue, for: .normal) }
    }
    
    public var textAlignment: NSTextAlignment {
        get { titleLabel?.textAlignment ?? .natural }
        set { titleLabel?.textAlignment = newValue }
    }
    
    public var defaultUnderlineColor: UIColor? { tintColor }
}


//MARK: - Modifiers
extension TextDisplaying {
    
    /**
     Sets the displayed text.
     - Parameter text: The text to be set.
     */
    @discardableResult public func setText(_ text: String) -> Self {
        displayedText = text
        return self
    }
    
    /**
     Retrieve the displayed text.
     */
    public func getText() -> String? {
        displayedText
    }
    
    /**
     Sets the color of the displayed text.
     - Parameter color: The set color.
     */
    @discardableResult public func coloredText(_ color: UIColor) -> Self {
        displayedColor = color
        return self
    }
    
    /**
     Sets the alignment of the displayed text.
     - Parameter alignment: The desired text alignment.
     */
    @discardableResult public func setTextAlignment(_ alignment: NSTextAlignment) -> Self {
        textAlignment = alignment
        return self
    }
    
    /**
     Sets the font of the displayed text.
     */
    @discardableResult public func fonted(_ font: UIFont) -> Self {
        displayedFont = font
        return self
    }
    
    /**
     Sets the font of the displayed text.
     - Parameter type: The type of font to be rendered (custom font or a the system font).
     - Parameter size: The size of the rendered font.
     - Parameter weight: The weight of the rendered font.
     */
    @discardableResult public func fonted(
        ofType type: FontType,
        size: CGFloat,
        weight: UIFont.Weight = .regular
    ) -> Self {
        fonted(type.font(size: size, weight: weight))
    }
    
    /**
     Sets the system font with a given size.
     - Parameter size: The size of the rendered font.
     */
    @discardableResult public func setSystemFont(with size: CGFloat) -> Self {
        fonted(.systemFont(ofSize: size))
    }
    
    /**
     Displays an underlined text.
     - Parameter text: The underlined text to be displayed.
     - Parameter tintColor: The color of the rendered underlined text. If not specified, a UIButton uses its tint color and the other views keep their text color.
     */
    @discardableResult public func underlined(
        text: String,
        tintColor: UIColor? = nil
    ) -> Self {
        displayedAttributedText = NSAttributedString(string: text, attributes: [
            .underlineStyle: NSUnderlineStyle.single.rawValue,
            .foregroundColor: tintColor ?? defaultUnderlineColor ?? self.tintColor as UIColor
        ])
        return self
    }
}


extension FontType {
    func font(size: CGFloat, weight: UIFont.Weight) -> UIFont {
        switch self {
        case .system:
            return .systemFont(ofSize: size, weight: weight)
        case .custom(let name):
            if let customFont = UIFont(name: name, size: size) {
                return customFont
            }
            logger.error("Font '\(name, privacy: .public)' was not found, using the system font instead.")
            return .systemFont(ofSize: size, weight: weight)
        }
    }
}
