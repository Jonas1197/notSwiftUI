//
//  TextEditing.swift
//  
//

import UIKit

/// A view the user types into: UITextField and UITextView.
@MainActor public protocol TextEditing: UntypedModifiers {
    var keyboardType: UIKeyboardType { get set }
    var autocorrectionType: UITextAutocorrectionType { get set }
    var autocapitalizationType: UITextAutocapitalizationType { get set }
}

extension UITextField: TextEditing { }
extension UITextView: TextEditing { }


//MARK: - Modifiers
extension TextEditing {
    
    /**
     Set the keyboard type to be used by the user upon editing.
     - Parameter type: The desired type of the keyboard.
     */
    @discardableResult public func setKeyboardType(_ type: UIKeyboardType) -> Self {
        keyboardType = type
        return self
    }
    
    /**
     Corrects the entered text (this is true by default).
     - Parameter corrects: Specifies whether to correct the entered text or not.
     */
    @discardableResult public func correctsEnteredText(_ corrects: Bool = true) -> Self {
        autocorrectionType = corrects ? .yes : .no
        return self
    }
    
    /**
     Auto capitalizes the entered text (sentences by default).
     */
    @discardableResult public func autoCapitilized(_ type: UITextAutocapitalizationType = .sentences) -> Self {
        autocapitalizationType = type
        return self
    }
}
