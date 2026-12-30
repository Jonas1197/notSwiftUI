//
//  Closurable.swift
//  
//
//  Created by Jonas Gamburg on 16/04/2022.
//

import Foundation
import UIKit

/// Only its address is used, as the key of the associated object.
nonisolated(unsafe) private var actionKey: Void?

/// Marks the recognizer installed by `addAction(_:)`, to tell it apart from the app's own.
private final class ActionTapGestureRecognizer: UITapGestureRecognizer { }


extension UIView {
    private var _action: (() -> ())? {
        get {
            return objc_getAssociatedObject(self, &actionKey) as? () -> ()
        }
        set {
            objc_setAssociatedObject(self, &actionKey, newValue, objc_AssociationPolicy.OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        }
    }

    convenience public init(action: @escaping () -> ()) {
        self.init()
        addAction(action)
    }

    /// Runs the closure on tap. A view holds one action: adding another replaces it.
    public func addAction(_ action: @escaping () -> ()) {
        _action = action
        
        if let button = self as? UIButton {
            button.addTarget(self, action: #selector(pressed(_:)), for: .touchUpInside)
            
        } else if gestureRecognizers?.contains(where: { $0 is ActionTapGestureRecognizer }) != true {
            let tap = ActionTapGestureRecognizer(target: self, action: #selector(pressed(_:)))
            addGestureRecognizer(tap)
        }
    }

    @objc private func pressed(_ sender: Any) {
        _action?()
    }
}
