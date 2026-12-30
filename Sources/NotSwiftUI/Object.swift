//
//  Object.swift
//  
//
//  Created by Jonas Gamburg on 19/12/2021.
//

import UIKit

public enum FixState {
    case filled
    case centered
    case notFixed
}

public enum FontType {
    case system
    case custom(String)
}

/**
 Describes a view and creates it, keeping its concrete type: `Object.label(...).create()` returns a UILabel.
 
 Add your own the same way:
 
     extension Object where View == BadgeView {
         static func badge(count: Int) -> Object { Object { BadgeView(count: count) } }
     }
 */
@MainActor public struct Object<View: UIView> {
    private let make: () -> View
    
    public init(_ make: @escaping () -> View) {
        self.make = make
    }
    
    /**
     Creates the described view, ready for Auto Layout. Every call creates a new view.
     */
    public func create() -> View {
        let view = make()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }
}


//MARK: - Views & shapes
extension Object where View == UIView {
    
    /**
     Declare a UIView with a background color and no specific size. Size can be later assigned to either using constraints or frames.
     - Parameter backgroundColor: The color of the declared UIView.
     */
    public static func view(backgroundColor: UIColor = .black) -> Object {
        Object {
            let view = UIView()
            view.backgroundColor = backgroundColor
            return view
        }
    }
    
    /**
     Declare a UIView with a specific width and height to create a colored rectangle.
     - Parameter color: The color of the declared rectangle.
     - Parameter width: The width of the declared rectangle.
     - Parameter height: The height of the declared rectangle.
     */
    public static func rectangle(
        color: UIColor = .black,
        width: Double,
        height: Double
    ) -> Object {
        Object {
            let view = UIView()
            
            NSLayoutConstraint.activate([
                view.widthAnchor.constraint(equalToConstant: width),
                view.heightAnchor.constraint(equalToConstant: height)
            ])
            
            view.backgroundColor = color
            return view
        }
    }
    
    /**
     Declare a UIView with a specific color and diameter, which will be rendered as a circle.
     - Parameter color: The color the declared circle.
     - Parameter size: The diameter of the declared circle.
     */
    public static func circle(
        color: UIColor = .black,
        size: Double
    ) -> Object {
        Object {
            let view = UIView()
            
            NSLayoutConstraint.activate([
                view.widthAnchor.constraint(equalToConstant: size),
                view.heightAnchor.constraint(equalToConstant: size)
            ])
            
            view.backgroundColor = color
            return view.rounded(size / 2)
        }
    }
}


//MARK: - Text
extension Object where View == UILabel {
    
    /**
     Delare a UILabel with text and text alignment and text color. Background color can be also left unspecified and will default to a clear color.
     - Parameter text: The text to be displayed on the label.
     - Parameter textAlignment: The alignment of the displayed text.
     - Parameter textColor: The color of the text.
     */
    public static func label(
        text: String,
        textAlignment: NSTextAlignment,
        backgroundColor: UIColor = .clear,
        textColor: UIColor
    ) -> Object {
        Object {
            let label = UILabel()
            label.text = text
            label.backgroundColor = backgroundColor
            label.textColor = textColor
            label.textAlignment = textAlignment
            return label
        }
    }
}


//MARK: - Text input
extension Object where View == UITextField {
    
    public static func textfield(
        text: String = "",
        placeholder: String = "",
        borderStyle: UITextField.BorderStyle = .roundedRect,
        keyboardType: UIKeyboardType,
        textAlignment: NSTextAlignment = .natural,
        isSecureTextEntry: Bool = false
    ) -> Object {
        Object {
            let textfield = UITextField()
            textfield.text = text
            textfield.placeholder = placeholder
            textfield.borderStyle = borderStyle
            textfield.keyboardType = keyboardType
            textfield.textAlignment = textAlignment
            textfield.isSecureTextEntry = isSecureTextEntry
            return textfield
        }
    }
}


//MARK: - Buttons
extension Object where View == UIButton {
    
    /**
     Declare a UIButton with a title, background color and tint color.
     - Parameter text: The text to be displayed on the button's label.
     - Parameter backgroundColor: The background color of the button.
     - Parameter tintColor: The tint color of the button.
     */
    public static func button(
        text: String = "",
        backgroundColor: UIColor,
        tintColor: UIColor,
        titleColor: UIColor = .white
    ) -> Object {
        Object {
            let button = UIButton()
            button.backgroundColor = backgroundColor
            button.tintColor = tintColor
            button.setTitleColor(titleColor, for: .normal)
            button.setTitle(text, for: .normal)
            return button
        }
    }
    
    /**
     Declare a UIButton with an image, background color and tint color. The text is by default empty as the image would cover it.
     - Parameter image: The image to be dispalyed for the button.
     - Parameter text: The text to be displayed on the button's label.
     - Parameter backgroundColor: The background color of the button.
     - Parameter tintColor: The tint color of the button.
     */
    public static func buttonWithImage(
        image: UIImage?,
        text: String = "",
        backgroundColor: UIColor,
        tintColor: UIColor
    ) -> Object {
        Object {
            let button = UIButton()
            button.backgroundColor = backgroundColor
            button.tintColor = tintColor
            button.setTitle(text, for: .normal)
            button.setImage(image, for: .normal)
            return button
        }
    }
    
    /**
     Declare a button with an SFSymbol's name, a point size, weight and scale. The title of the button would by default be empty. Tint color as well as background color are by defauly white and clear respectively.
     - Parameter title: The text to be displayed on the button's label.
     - Parameter symbolName: The name of the SFSymbol to be displayed on the button.
     - Parameter pointSize: The size of the presented SFSymbol.
     - Parameter weight: The weight of the SFSymbol's font.
     - Parameter tintColor: The tint color of the displayed SFSymbol. This is set to white if not specified otherwise.
     - Parameter backgroundColor: The background color of the UIButton. This is set to clear if not specified otherwise.
     */
    public static func buttonWithSymbol(
        title: String = "",
        symbolName: String,
        pointSize: CGFloat,
        weight: UIImage.SymbolWeight,
        scale: UIImage.SymbolScale,
        tintColor: UIColor = .white,
        backgroundColor: UIColor = .clear
    ) -> Object {
        Object {
            let button = UIButton()
            
            let configuration = UIImage.SymbolConfiguration(
                pointSize: pointSize,
                weight: weight,
                scale: scale
            )
            
            let image = UIImage(
                systemName: symbolName,
                withConfiguration: configuration
            )
            
            button.tintColor = tintColor
            button.backgroundColor = backgroundColor
            button.setImage(image, for: .normal)
            button.setTitle(title, for: .normal)
            return button
        }
    }
}


//MARK: - Switch
extension Object where View == UISwitch {
    
    /**
     Delcare a UISwitch with a title, target and a selector.
     - Parameter title: The title to be displayed for the UISwitch.
     - Parameter target: The target of the UISwitch.
     - Parameter action: The action to be fired once the UISwitch's value has changed.
     */
    public static func switchElement(
        target: Any,
        action: Selector
    ) -> Object {
        Object {
            let switchElement = UISwitch()
            
            switchElement.addTarget(
                target,
                action: action,
                for: .valueChanged
            )
            
            return switchElement
        }
    }
}


//MARK: - Images
extension Object where View == UIImageView {
    
    /**
     Declare a UIImageView with an image and content mode. Background color will be by default clear if not specified otherwise.
     - Parameter image: The UIImage to be displayed in the created UIImageView.
     - Parameter cotentMode: The content mode of the displayed image within the UIImageView.
     - Parameter backgroundColor: The background color of the UIImageView. If not specifically specified this will be set to clear.
     */
    public static func imageViewWithImage(
        image: UIImage?,
        contentMode: UIImageView.ContentMode,
        backgroundColor: UIColor = .clear
    ) -> Object {
        Object {
            let imageView = UIImageView(image: image)
            imageView.contentMode = contentMode
            imageView.backgroundColor = backgroundColor
            return imageView
        }
    }
    
    /**
     Declare a UIImageView with an SFSymbol's name, its pointSize, content mode, symbol weight, symbol scale and tint color.
     - Parameter symbolName: The name associated with an SFSymbol to be displayed.
     - Parameter pointSize: The size of the displayed SFSymbol.
     - Parameter contentMode: The content mode of the declared UIImageView.
     - Parameter weight: The symbol weight of the displayed SFSymbol.
     - Parameter scale: The symbol scale of the displayed SFSymbol.
     - Parameter tintColor: The tint color of the displayed SFSymbol.
     */
    public static func imageViewWithSFSymbol(
        symbolName: String,
        pointSize: CGFloat,
        contentMode: UIImageView.ContentMode,
        weight: UIImage.SymbolWeight,
        scale: UIImage.SymbolScale,
        tintColor: UIColor
    ) -> Object {
        Object {
            let imageView = UIImageView()
            
            let configuration = UIImage.SymbolConfiguration(
                pointSize: pointSize,
                weight: weight,
                scale: scale
            )
            
            let image = UIImage(
                systemName: symbolName,
                withConfiguration: configuration
            )
            
            imageView.image   = image
            imageView.tintColor   = tintColor
            imageView.contentMode = contentMode
            return imageView
        }
    }
}


//MARK: - Stacks
extension Object where View == UIStackView {
    
    /**
     Delcare a UIStackView with a horizontal axis from an array of UIViews, with spacing between each view, alignment and distribution.
     - Parameter arrangedSubviews: An array of UIViews to be stacked.
     - Parameter spacing: The spacing between the views.
     - Parameter alignment: The alignment of the stacked views.
     - Parameter distribution: Teh distribution of the stacked views.
     */
    public static func hstack(
        arrangedSubviews: [UIView],
        spacing: CGFloat,
        alignment: UIStackView.Alignment,
        distribution: UIStackView.Distribution
    ) -> Object {
        Object {
            let stackView = UIStackView()
            for subview in arrangedSubviews {
                stackView.addArrangedSubview(subview)
            }
            
            stackView.distribution = distribution
            stackView.alignment = alignment
            stackView.axis = .horizontal
            stackView.spacing = spacing
            return stackView
        }
    }
    
    /**
     Delcare a UIStackView with a vertical axis from an array of UIViews, with spacing between each view, alignment and distribution.
     - Parameter arrangedSubviews: An array of UIViews to be stacked.
     - Parameter spacing: The spacing between the views.
     - Parameter alignment: The alignment of the stacked views.
     - Parameter distribution: Teh distribution of the stacked views.
     */
    public static func vstack(
        arrangedSubviews: [UIView],
        spacing: CGFloat,
        alignment: UIStackView.Alignment,
        distribution: UIStackView.Distribution
    ) -> Object {
        Object {
            let stackView = UIStackView()
            for subview in arrangedSubviews {
                stackView.addArrangedSubview(subview)
            }
            
            stackView.distribution = distribution
            stackView.alignment = alignment
            stackView.axis = .vertical
            stackView.spacing = spacing
            return stackView
        }
    }
}
