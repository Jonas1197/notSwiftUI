//
//  File.swift
//  
//
//  Created by Jonas Gamburg on 19/12/2021.
//

import UIKit

public enum ChainedAction {
    case animation(
        duration: TimeInterval,
        delay: TimeInterval = 0,
        options: UIView.AnimationOptions = [.allowUserInteraction, .curveEaseOut],
        completion: AnimationComplition,
        endAnimationComplition: FinishedAnimationComplition? = nil
    )
}


//MARK: - Modifiers for every view
extension UIView {
 
    static public func animatedOnMainThread(
        withDuration duration: TimeInterval,
        delay: TimeInterval = 0,
        options: AnimationOptions,
        _ animations: @escaping () -> Void,
        completion: ((Bool) -> Void)? = nil
    ) {
        DispatchQueue.main.async {
            UIView.animate(withDuration: duration, delay: delay, options: options, animations: animations, completion: completion)
        }
    }
    
    /**
     Apply a shadow to effect to a the object with a given color, offest, radius and opacity.
     - Parameter color: The color of the rendered shadow effect.
     - Parameter offest: The offset of the rendered shadow effect.
     - Parameter radius: The radius of the rendered shadow effect.
     - Parameter opacity: The opacity of the rendered shadow effect.
     */
    @discardableResult public func shadowed(
        with color: UIColor,
        offset: CGSize,
        radius: CGFloat,
        _ opacity: Float
    ) -> Self {
        layer.shadowColor   = color.cgColor
        layer.shadowOffset  = offset
        layer.shadowRadius  = radius
        layer.shadowOpacity = opacity
        return self
    }
    
    /**
     Changes the opacity property of layer of the current object. Default translucent value is 0.6.
     - Parameter opacity: Opacity value to be applied to the layer.opacity property of the object.
     */
    @discardableResult public func translucent(
        _ opacity: Float = 0.6
    ) -> Self {
        layer.opacity = opacity
        return self
    }
    
    /**
     Sets the layer.opacity property of the object to 0 hence rendering it invisible.
     */
    @discardableResult public func invisible() -> Self {
        layer.opacity = 0
        return self
    }
    
    /**
     Sets the layer.opacity property of the object to 1 hence rendering it visible.
     */
    @discardableResult public func visible() -> Self {
        layer.opacity = 1
        return self
    }
    
    /**
     Sets the isHidden property of the object to true hence hiding it from the view.
     */
    @discardableResult public func hidden() -> Self {
        isHidden = true
        return self
    }
    
    /**
     Sets the isHidden property of the object to false hence showing it on the view.
     */
    @discardableResult public func showing() -> Self {
        isHidden = false
        return self
    }
    
    @discardableResult public func userInteractable(
        _ enabled: Bool
    ) -> Self {
        isUserInteractionEnabled = enabled
        return self
    }
    
    /**
     Sets the backgroundColor property of the object with a given UIColor.
     - Parameter color: The set background color.
     */
    @discardableResult public func backgroundColored(
        _ color: UIColor
    ) -> Self {
        backgroundColor = color
        return self
    }
    
    /**
     Sets the tintColor property of the object with a given UIColor.
     - Parameter color: The set tint color.
     */
    @discardableResult public func tintColored(
        _ color: UIColor
    ) -> Self {
        tintColor = color
        return self
    }
    
    //TODO:
    @discardableResult public func rounded(
        _ radius: CGFloat
    ) -> Self {
        layer.cornerRadius = radius
        layer.layoutIfNeeded()
        return self
    }
    
    /**
     Apply a border with a color and width to the object.
     - Parameter width: The width of the rendered border.
     - Parameter color: The color of the rendered border.
     */
    @discardableResult public func bordered(
        width: CGFloat,
        color: UIColor? = nil
    ) -> Self {
        if let color = color {
            layer.borderColor = color.cgColor
        }
        
        layer.borderWidth = width
        return self
    }
    
    @available(*, deprecated, renamed: "targeted")
    public func addTarget(_ target: Any, action: Selector) {
        if self is UIButton {
            (self as! UIButton).addTarget(target, action: action, for: .touchUpInside)
        } else {
            let tap = UITapGestureRecognizer(target: target, action: action)
            addGestureRecognizer(tap)
        }
    }
    
    /**
     Performs an animation with a duration, delay, options, whether to perform the animation on the main queue or not (will be performed on main queue by default) and provides a compliton once the animation has finished.
     - Parameter duration: The total duration of the animations, measured in seconds. If you specify a negative value or 0, the changes are made without animating them.
     - Parameter delay: The amount of time (measured in seconds) to wait before beginning the animations. By default this value will be 0 to begin the animations immediately.
     - Parameter options: A mask of options indicating how you want to perform the animations. For a list of valid constants, see
     - Parameter onMainQueue: Decides whether to run the animations on the main queue or not.
     - Parameter complition: A block object containing the changes to commit to the views. This is where you programmatically change any animatable properties of the views in your view hierarchy. This block takes no parameters and has no return value. This parameter must not be NULL.
     - Parameter endAnimationComplition: A block object to be executed when the animation sequence ends. This block has no return value and takes a single Boolean argument that indicates whether or not the animations actually finished before the completion handler was called. If the duration of the animation is 0, this block is performed at the beginning of the next run loop cycle. This parameter may be NULL.
     */
    @discardableResult public func animated(
        withDuration duration: TimeInterval,
        andDelay delay: TimeInterval = 0,
        withOptions options: UIView.AnimationOptions = [.allowUserInteraction, .curveEaseOut],
        onMainThread: Bool = true,
        _ completion: @escaping AnimationComplition,
        _ endAnimationComplition: FinishedAnimationComplition? = nil) -> Self {
        
        if onMainThread {
            DispatchQueue.main.async {
                UIView.animate(withDuration: duration,
                               delay: delay,
                               options: options,
                               animations: completion,
                               completion: endAnimationComplition)
            }
        } else {
            UIView.animate(withDuration: duration,
                           delay: delay,
                           options: options,
                           animations: completion,
                           completion: endAnimationComplition)
        }
        
        return self
    }
    
    /**
     Determines whether subviews are confined to the bounds of the view - sets 'true' by default.
     */
    @discardableResult public func clipsedToBounds(
        _ clipsed: Bool = true
    ) -> Self {
        clipsToBounds = clipsed
        return self
    }
    
    /**
     Adds an action to a UIButton or a view. Action added for any view which is not a UIButton will be implemented as a tap.
     - Parameter target: The target object—that is, the object whose action method is called. If you specify nil, UIKit searches the responder chain for an object that responds to the specified action message and delivers the message to that object.
     
     - Parameter action: A selector identifying the action method to be called. You may specify a selector whose signature matches any of the signatures in Listing 1. This parameter must not be nil.
     */
    @discardableResult public func targeted(_ target: Any, action: Selector) -> Self {
        if self is UIButton {
            (self as! UIButton).addTarget(target, action: action, for: .touchUpInside)
        } else {
            let tap = UITapGestureRecognizer(target: target, action: action)
            addGestureRecognizer(tap)
        }
        
        return self
    }
    
    @discardableResult public func performs(_ action: @escaping () -> ()) -> Self {
        if self is UIButton {
            (self as! UIButton).addAction(action)
            
        } else {
            addAction(action)
        }
        
        return self
    }
}


//MARK: - Fixing views
extension UIView {
    
    @discardableResult public func placed(in parentView: UIView) -> Self {
        translatesAutoresizingMaskIntoConstraints = false
        parentView.addSubview(self)
        return self
    }
    
    @discardableResult public func constrainted(_ constraints: [NotSwiftUIConstraint]) -> Self {
        
        for constraint in constraints {
            if let layoutConstraint = constraint.layoutConstraint {
                layoutConstraint.isActive = true
                
            } else if let layoutConstraint = makeLayoutConstraint(from: constraint) {
                translatesAutoresizingMaskIntoConstraints = false
                layoutConstraint.isActive = true
                
            } else {
                let anchor = constraint.anchor.map { "\($0)" } ?? "none"
                logger.error("Skipped a constraint: anchor '\(anchor, privacy: .public)' is missing or has no matching relativeAnchor.")
            }
        }
        
        return self
    }
    
    /// Returns nil if the anchor is missing, or if the relative anchor is missing or belongs to another axis.
    private func makeLayoutConstraint(from constraint: NotSwiftUIConstraint) -> NSLayoutConstraint? {
        let constant = constraint.constant
        let relativeAnchor = constraint.relativeAnchor
        
        func vertical(_ anchor: NSLayoutYAxisAnchor) -> NSLayoutConstraint? {
            (relativeAnchor as? NSLayoutYAxisAnchor).map { anchor.constraint(equalTo: $0, constant: constant) }
        }
        
        func horizontal(_ anchor: NSLayoutXAxisAnchor) -> NSLayoutConstraint? {
            (relativeAnchor as? NSLayoutXAxisAnchor).map { anchor.constraint(equalTo: $0, constant: constant) }
        }
        
        func dimension(_ anchor: NSLayoutDimension) -> NSLayoutConstraint? {
            guard let relativeAnchor = relativeAnchor else {
                return anchor.constraint(equalToConstant: constant)
            }
            return (relativeAnchor as? NSLayoutDimension).map { anchor.constraint(equalTo: $0, constant: constant) }
        }
        
        switch constraint.anchor {
        case .top:      return vertical(topAnchor)
        case .bottom:   return vertical(bottomAnchor)
        case .centerY:  return vertical(centerYAnchor)
        case .leading:  return horizontal(leadingAnchor)
        case .trailing: return horizontal(trailingAnchor)
        case .centerX:  return horizontal(centerXAnchor)
        case .width:    return dimension(widthAnchor)
        case .height:   return dimension(heightAnchor)
        case nil:       return nil
        }
    }
    
    @discardableResult public func centered(in view: UIView) -> Self {
        translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(self)
        NSLayoutConstraint.activate([
            self.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            self.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
        
        return self
    }
    
    @discardableResult public func filled(in view: UIView,
                     leadingPadding:  CGFloat = 0,
                     trailingPadding: CGFloat = 0,
                     topPadding:      CGFloat = 0,
                     bottomPadding:   CGFloat = 0) -> Self {
        
        translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(self)
        NSLayoutConstraint.activate([
            self.leadingAnchor.constraint(equalTo:  view.leadingAnchor,  constant: leadingPadding),
            self.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: trailingPadding),
            self.topAnchor.constraint(equalTo:      view.topAnchor,      constant: topPadding),
            self.bottomAnchor.constraint(equalTo:   view.bottomAnchor,   constant: bottomPadding)
        ])
        
        return self
    }
    
    @discardableResult public func filled(in view: UIView,
                       bellow topView: UIView,
                       withPadding padding: CGFloat = 0) -> Self {
        translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(self)
        NSLayoutConstraint.activate([
            self.leadingAnchor.constraint(equalTo:  view.leadingAnchor),
            self.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            self.topAnchor.constraint(equalTo:      topView.bottomAnchor, constant: padding),
            self.bottomAnchor.constraint(equalTo:   view.bottomAnchor)
        ])
        
        return self
    }
    
    @discardableResult public func chain(with action: ChainedAction) -> Self {
        switch action {
        case .animation(let duration, let delay, let options, let completion, let endAnimationComplition):
            DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
                UIView.animate(withDuration: duration,
                               delay: 0,
                               options: options,
                               animations: completion,
                               completion: endAnimationComplition)
            }
        }
        
        return self
    }
    
    /**
     Apply a gradient starting from the top and moving all the way to the bottom. The gradient resizes with the view, and calling this again replaces its colors.
     - Parameter topColor: The color which starts at the top.
     - Parameter bottomColor: The color which continues after the top color ahs been applied.
     */
    @discardableResult public func setGradientBackground(topColor tColor: UIColor, bottomColor bColor: UIColor) -> Self {
        let existingLayer       = layer.sublayers?.lazy.compactMap { $0 as? BackgroundGradientLayer }.first
        let gradientLayer       = existingLayer ?? BackgroundGradientLayer()
        gradientLayer.colors    = [tColor.cgColor, bColor.cgColor]
        gradientLayer.locations = [0.0, 1.0]
        gradientLayer.fill(layer)
        
        return self
    }
 }


@MainActor extension Array where Element: UIView {
    @discardableResult public func vstacked(
        spacing: CGFloat = 0,
        alignment: UIStackView.Alignment,
        distribution: UIStackView.Distribution
    ) -> UIStackView {
        return Object.vstack(
            arrangedSubviews: self,
            spacing: spacing,
            alignment: alignment,
            distribution: distribution
        ).create()
    }
    
    @discardableResult public func hstacked(
        spacing: CGFloat = 0,
        alignment: UIStackView.Alignment,
        distribution: UIStackView.Distribution
    ) -> UIStackView {
        return Object.hstack(
            arrangedSubviews: self,
            spacing: spacing,
            alignment: alignment,
            distribution: distribution
        ).create()
    }
    
    @discardableResult public func placed(
        in parentView: UIView
    ) -> [Element] {
        for subview in self {
            subview.translatesAutoresizingMaskIntoConstraints = false
            parentView.addSubview(subview)
        }
        
        return self
    }
}


@MainActor extension Array where Element == NSLayoutConstraint? {
    @discardableResult public func activate() -> [NSLayoutConstraint?] {
        forEach { $0?.isActive = true }
        return self
    }
    
    @discardableResult public func deactivate() -> [NSLayoutConstraint?] {
        forEach { $0?.isActive = false }
        return self
    }
}
