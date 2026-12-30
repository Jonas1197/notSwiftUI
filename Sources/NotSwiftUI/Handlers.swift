//
//  Handlers.swift
//  
//
//  Created by Jonas Gamburg on 19/12/2021.
//

import UIKit

public typealias VoidHandler = () -> Void
public typealias AnimationComplition = () -> Void
public typealias FinishedAnimationComplition = (Bool) -> Void

@available(*, deprecated, renamed: "UIView")
public typealias Objectified = UIView
