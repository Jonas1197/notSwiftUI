//
//  Stacks.swift
//  
//

import UIKit

/// Collects the views listed in a stack's closure. Supports `if`, `if let`, `switch`, `for` and arrays of views.
@resultBuilder @MainActor public enum StackBuilder {
    public static func buildExpression(_ view: UIView) -> [UIView] { [view] }
    public static func buildExpression(_ views: [UIView]) -> [UIView] { views }
    public static func buildBlock(_ views: [UIView]...) -> [UIView] { views.flatMap { $0 } }
    public static func buildOptional(_ views: [UIView]?) -> [UIView] { views ?? [] }
    public static func buildEither(first views: [UIView]) -> [UIView] { views }
    public static func buildEither(second views: [UIView]) -> [UIView] { views }
    public static func buildArray(_ views: [[UIView]]) -> [UIView] { views.flatMap { $0 } }
    public static func buildLimitedAvailability(_ views: [UIView]) -> [UIView] { views }
}


/**
 Stacks views vertically in a UIStackView. The closure runs once: to change the content later, use the returned stack view.
 
     VStack(spacing: 8) {
         titleLabel
         if showsButton { button }
     }
 */
@MainActor public func VStack(
    spacing: CGFloat = 0,
    alignment: UIStackView.Alignment = .fill,
    distribution: UIStackView.Distribution = .fill,
    @StackBuilder content: () -> [UIView]
) -> UIStackView {
    content().vstacked(spacing: spacing, alignment: alignment, distribution: distribution)
}

/**
 Stacks views horizontally in a UIStackView. The closure runs once: to change the content later, use the returned stack view.
 */
@MainActor public func HStack(
    spacing: CGFloat = 0,
    alignment: UIStackView.Alignment = .fill,
    distribution: UIStackView.Distribution = .fill,
    @StackBuilder content: () -> [UIView]
) -> UIStackView {
    content().hstacked(spacing: spacing, alignment: alignment, distribution: distribution)
}
