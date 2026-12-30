import XCTest
@testable import NotSwiftUI

@MainActor private func makeParent() -> UIView {
    UIView(frame: CGRect(x: 0, y: 0, width: 200, height: 100))
}


//MARK: - Text & fonts
@MainActor final class TextTests: XCTestCase {
    
    func testUnderlinedWithoutTintKeepsTextColor() {
        let label = UILabel()
        label.textColor = .red
        label.underlined(text: "Hello")
        
        let attributes = label.attributedText?.attributes(at: 0, effectiveRange: nil)
        XCTAssertEqual(label.getText(), "Hello")
        XCTAssertEqual(attributes?[.foregroundColor] as? UIColor, .red)
        XCTAssertEqual(attributes?[.underlineStyle] as? Int, NSUnderlineStyle.single.rawValue)
    }
    
    @available(*, deprecated) // Covers deprecated API
    func testUnderlinedWithoutTintWorksForEveryView() {
        XCTAssertEqual(UITextField().underlined(text: "a").getText(), "a")
        XCTAssertEqual(UITextView().underlined(text: "b").getText(), "b")
        UIView().underlined(text: "ignored")
    }
    
    func testUnderlinedButtonWithoutTintUsesTintColor() {
        let button = UIButton()
        button.tintColor = .green
        button.underlined(text: "Tap")
        
        let title = button.attributedTitle(for: .normal)
        XCTAssertEqual(title?.string, "Tap")
        XCTAssertEqual(title?.attribute(.foregroundColor, at: 0, effectiveRange: nil) as? UIColor, .green)
    }
    
    func testUnderlinedWithExplicitTint() {
        let label = UILabel().underlined(text: "Hello", tintColor: .blue)
        XCTAssertEqual(label.attributedText?.attribute(.foregroundColor, at: 0, effectiveRange: nil) as? UIColor, .blue)
    }
    
    func testMissingCustomFontFallsBackToSystemFont() {
        let label = UILabel().fonted(ofType: .custom("No Such Font"), size: 21, weight: .bold)
        XCTAssertEqual(label.font, .systemFont(ofSize: 21, weight: .bold))
    }
    
    func testExistingCustomFontIsUsed() {
        let label = UILabel().fonted(ofType: .custom("Helvetica"), size: 21)
        XCTAssertEqual(label.font.fontName, "Helvetica")
        XCTAssertEqual(label.font.pointSize, 21)
    }
    
    @available(*, deprecated) // Covers deprecated API
    func testSetAndGetText() {
        XCTAssertEqual(UILabel().setText("a").getText(), "a")
        XCTAssertEqual(UITextField().setText("b").getText(), "b")
        XCTAssertEqual(UITextView().setText("c").getText(), "c")
        XCTAssertEqual(UIButton().setText("d").getText(), "d")
        XCTAssertNil(UIView().setText("e").getText())
    }
}


//MARK: - Layout
@MainActor final class LayoutTests: XCTestCase {
    
    func testFilledLaysOutAPlainView() {
        let parent = makeParent()
        let view = UIView().filled(in: parent, leadingPadding: 10, trailingPadding: -20, topPadding: 5, bottomPadding: -15)
        parent.layoutIfNeeded()
        XCTAssertEqual(view.frame, CGRect(x: 10, y: 5, width: 170, height: 80))
    }
    
    func testFilledBellowLaysOutAPlainView() {
        let parent = makeParent()
        let top = UIView(frame: CGRect(x: 0, y: 0, width: 200, height: 30))
        parent.addSubview(top)
        let view = UIView().filled(in: parent, bellow: top, withPadding: 10)
        parent.layoutIfNeeded()
        XCTAssertEqual(view.frame, CGRect(x: 0, y: 40, width: 200, height: 60))
    }
    
    func testCenteredCentersAPlainView() {
        let parent = makeParent()
        let view = UIView().centered(in: parent)
        view.constrainted([.init(anchor: .width, constant: 40), .init(anchor: .height, constant: 20)])
        parent.layoutIfNeeded()
        XCTAssertEqual(view.frame, CGRect(x: 80, y: 40, width: 40, height: 20))
    }
    
    func testConstraintedSupportsEveryAnchor() {
        let parent = makeParent()
        let edges = UIView().placed(in: parent).constrainted([
            .init(anchor: .top, constant: 1, relativeAnchor: parent.topAnchor),
            .init(anchor: .bottom, constant: -2, relativeAnchor: parent.bottomAnchor),
            .init(anchor: .leading, constant: 3, relativeAnchor: parent.leadingAnchor),
            .init(anchor: .trailing, constant: -4, relativeAnchor: parent.trailingAnchor)
        ])
        let middle = UIView().placed(in: parent).constrainted([
            .init(anchor: .centerX, relativeAnchor: parent.centerXAnchor),
            .init(anchor: .centerY, relativeAnchor: parent.centerYAnchor),
            .init(anchor: .width, constant: -100, relativeAnchor: parent.widthAnchor),
            .init(anchor: .height, constant: 50)
        ])
        parent.layoutIfNeeded()
        XCTAssertEqual(edges.frame, CGRect(x: 3, y: 1, width: 193, height: 97))
        XCTAssertEqual(middle.frame, CGRect(x: 50, y: 25, width: 100, height: 50))
    }
    
    func testConstraintedLaysOutAPlainSubview() {
        let parent = makeParent()
        let view = UIView()
        parent.addSubview(view)
        view.constrainted([
            .init(anchor: .top, relativeAnchor: parent.topAnchor),
            .init(anchor: .leading, relativeAnchor: parent.leadingAnchor),
            .init(anchor: .width, constant: 40),
            .init(anchor: .height, constant: 20)
        ])
        parent.layoutIfNeeded()
        XCTAssertEqual(view.frame, CGRect(x: 0, y: 0, width: 40, height: 20))
    }
    
    func testConstraintedActivatesCustomConstraint() {
        let view = UIView()
        let custom = view.widthAnchor.constraint(equalToConstant: 10)
        view.constrainted([.init(layoutConstraint: custom)])
        XCTAssertTrue(custom.isActive)
    }
    
    func testConstraintWithoutAnchorIsSkipped() {
        let view = UIView().constrainted([.init(constant: 3), .init(anchor: .width, constant: 40)])
        XCTAssertEqual(view.constraints.map(\.constant), [40])
    }
    
    func testConstraintWithoutRelativeAnchorIsSkipped() {
        let anchors: [SpecifiedAnchor] = [.top, .bottom, .leading, .trailing, .centerX, .centerY]
        let view = UIView().constrainted(anchors.map { .init(anchor: $0) })
        XCTAssertTrue(view.constraints.isEmpty)
    }
    
    func testConstraintWithMismatchedAxisIsSkipped() {
        let parent = makeParent()
        let view = UIView().placed(in: parent)
        view.constrainted([
            .init(anchor: .top, relativeAnchor: parent.leadingAnchor),
            .init(anchor: .width, relativeAnchor: parent.topAnchor)
        ])
        XCTAssertTrue(parent.constraints.isEmpty)
        XCTAssertTrue(view.constraints.isEmpty)
    }
    
    func testStacking() {
        let views = [UIView(), UIView()]
        let stack: UIStackView = views.vstacked(spacing: 4, alignment: .fill, distribution: .fill)
        XCTAssertEqual(stack.axis, .vertical)
        XCTAssertEqual(stack.spacing, 4)
        XCTAssertEqual(stack.arrangedSubviews, views)
    }
}


//MARK: - Gradient
@MainActor final class GradientTests: XCTestCase {
    
    private func gradients(in view: UIView) -> [CAGradientLayer] {
        view.layer.sublayers?.compactMap { $0 as? CAGradientLayer } ?? []
    }
    
    func testGradientFollowsFrameAndBounds() {
        let view = UIView().setGradientBackground(topColor: .red, bottomColor: .blue)
        view.frame = CGRect(x: 5, y: 5, width: 100, height: 50)
        XCTAssertEqual(gradients(in: view).first?.frame, CGRect(x: 0, y: 0, width: 100, height: 50))
        view.bounds.size = CGSize(width: 70, height: 30)
        XCTAssertEqual(gradients(in: view).first?.frame, CGRect(x: 0, y: 0, width: 70, height: 30))
    }
    
    func testGradientFollowsAutoLayout() {
        let parent = makeParent()
        let view = UIView().setGradientBackground(topColor: .red, bottomColor: .blue).filled(in: parent)
        parent.layoutIfNeeded()
        XCTAssertEqual(gradients(in: view).first?.frame, view.bounds)
        parent.frame.size = CGSize(width: 300, height: 400)
        parent.layoutIfNeeded()
        XCTAssertEqual(gradients(in: view).first?.frame, CGRect(x: 0, y: 0, width: 300, height: 400))
    }
    
    func testSettingGradientTwiceReplacesColors() {
        let view = UIView()
            .setGradientBackground(topColor: .red, bottomColor: .blue)
            .setGradientBackground(topColor: .green, bottomColor: .black)
        XCTAssertEqual(gradients(in: view).count, 1)
        XCTAssertEqual(gradients(in: view).first?.colors as? [CGColor], [UIColor.green.cgColor, UIColor.black.cgColor])
    }
    
    func testGradientLeavesForeignGradientLayersAlone() {
        let view = UIView()
        let own = CAGradientLayer()
        view.layer.addSublayer(own)
        view.setGradientBackground(topColor: .red, bottomColor: .blue)
        XCTAssertEqual(gradients(in: view).count, 2)
        XCTAssertTrue(own.superlayer === view.layer)
    }
    
    func testGradientDoesNotKeepItsViewAlive() {
        weak var weakView: UIView?
        autoreleasepool {
            let view = UIView().setGradientBackground(topColor: .red, bottomColor: .blue)
            view.frame.size = CGSize(width: 10, height: 10)
            weakView = view
        }
        XCTAssertNil(weakView)
    }
}


//MARK: - Actions
@MainActor final class ActionTests: XCTestCase {
    
    /// Buttons need no running app here: this invokes the registered target directly.
    private func tap(_ button: UIButton) {
        for target in button.allTargets {
            for action in button.actions(forTarget: target, forControlEvent: .touchUpInside) ?? [] {
                _ = (target as NSObject).perform(Selector(action), with: button)
            }
        }
    }
    
    func testSecondActionOnViewReusesTheRecognizer() {
        let view = UIView()
        view.addAction { }
        view.addAction { }
        XCTAssertEqual(view.gestureRecognizers?.count, 1)
    }
    
    func testActionAfterInitWithActionReusesTheRecognizer() {
        let view = UIView(action: { })
        view.performs { }
        XCTAssertEqual(view.gestureRecognizers?.count, 1)
    }
    
    func testActionCanBeAddedAgainAfterRemovingRecognizers() {
        let view = UIView()
        view.addAction { }
        view.gestureRecognizers?.forEach(view.removeGestureRecognizer)
        view.addAction { }
        XCTAssertEqual(view.gestureRecognizers?.count, 1)
    }
    
    func testLatestButtonActionRunsOnce() {
        var calls: [String] = []
        let button = UIButton()
        button.performs { calls.append("first") }
        button.performs { calls.append("second") }
        tap(button)
        XCTAssertEqual(calls, ["second"])
    }
}


//MARK: - Object
@MainActor final class ObjectTests: XCTestCase {
    
    // The annotations are the test: create() must return the concrete type.
    func testCreateKeepsTheConcreteType() {
        let label: UILabel = Object.label(text: "a", textAlignment: .right, textColor: .red).create()
        let field: UITextField = Object.textfield(text: "b", placeholder: "c", keyboardType: .URL, isSecureTextEntry: true).create()
        let button: UIButton = Object.button(text: "d", backgroundColor: .red, tintColor: .blue).create()
        let symbolButton: UIButton = Object.buttonWithSymbol(symbolName: "star", pointSize: 9, weight: .bold, scale: .large).create()
        let imageButton: UIButton = Object.buttonWithImage(image: UIImage(systemName: "star"), backgroundColor: .red, tintColor: .blue).create()
        let image: UIImageView = Object.imageViewWithImage(image: nil, contentMode: .center).create()
        let symbol: UIImageView = Object.imageViewWithSFSymbol(symbolName: "star", pointSize: 9, contentMode: .center, weight: .bold, scale: .large, tintColor: .red).create()
        let toggle: UISwitch = Object.switchElement(target: self, action: #selector(toggled)).create()
        let stack: UIStackView = Object.hstack(arrangedSubviews: [label, field], spacing: 3, alignment: .center, distribution: .fill).create()
        
        XCTAssertEqual(label.text, "a")
        XCTAssertEqual(label.textAlignment, .right)
        XCTAssertEqual(field.text, "b")
        XCTAssertEqual(field.placeholder, "c")
        XCTAssertEqual(field.keyboardType, .URL)
        XCTAssertTrue(field.isSecureTextEntry)
        XCTAssertEqual(button.title(for: .normal), "d")
        XCTAssertEqual(button.titleColor(for: .normal), .white)
        XCTAssertNotNil(symbolButton.image(for: .normal))
        XCTAssertNotNil(imageButton.image(for: .normal))
        XCTAssertEqual(image.contentMode, .center)
        XCTAssertNotNil(symbol.image)
        XCTAssertEqual(toggle.actions(forTarget: self, forControlEvent: .valueChanged)?.count, 1)
        XCTAssertEqual(stack.arrangedSubviews, [label, field])
        XCTAssertEqual(stack.axis, .horizontal)
        for view in [label, field, button, symbolButton, imageButton, image, symbol, toggle, stack] {
            XCTAssertFalse(view.translatesAutoresizingMaskIntoConstraints)
        }
    }
    
    @objc private func toggled() { }
    
    func testEveryCreateMakesANewView() {
        let object = Object.view(backgroundColor: .red)
        XCTAssertFalse(object.create() === object.create())
    }
    
    func testCustomObject() {
        let slider: UISlider = Object { UISlider() }.create()
        XCTAssertFalse(slider.translatesAutoresizingMaskIntoConstraints)
    }
    
    func testCircleHasSizeAndRadius() {
        let parent = makeParent()
        let circle = Object.circle(size: 30).create().centered(in: parent)
        parent.layoutIfNeeded()
        XCTAssertEqual(circle.frame.size, CGSize(width: 30, height: 30))
        XCTAssertEqual(circle.layer.cornerRadius, 15)
    }
}


//MARK: - Types
@MainActor final class TypeTests: XCTestCase {
    
    // The annotations are the test: each chain must compile to the concrete type.
    @available(*, deprecated) // Covers deprecated API
    func testChainsKeepTheConcreteType() {
        let label: UILabel = UILabel()
            .setText("a").coloredText(.red).fonted(.systemFont(ofSize: 9)).setNumberOfLines(3)
            .shadowed(with: .black, offset: .zero, radius: 1, 1).rounded(2).shake()
            .actionWithSpringAnimation { }
        XCTAssertEqual(label.text, "a")
        XCTAssertEqual(label.numberOfLines, 3)
        XCTAssertEqual(label.layer.shadowOpacity, 1)
        
        let button: UIButton = UIButton().setText("b").titleColor(.green).setInsets(
            forContentPadding: UIEdgeInsets(top: 1, left: 2, bottom: 3, right: 4), imageTitlePadding: 5
        )
        XCTAssertEqual(button.titleColor(for: .normal), .green)
        XCTAssertEqual(button.contentEdgeInsets, UIEdgeInsets(top: 1, left: 2, bottom: 3, right: 9))
        
        let field: UITextField = UITextField().setPlaceholder("p").setKeyboardType(.URL).setSecureTextEntry().rounded(1)
        XCTAssertEqual(field.getPlaceholder(), "p")
    }
    
    /// Runs the same modifiers on the concrete type and on a plain UIView reference.
    @available(*, deprecated) // Covers deprecated API
    func testTypedAndUntypedModifiersDoTheSame() {
        func check<View: TextDisplaying>(_ typed: View, _ other: View) {
            typed.setText("x").coloredText(.red).setTextAlignment(.right).fonted(ofType: .system, size: 30, weight: .bold)
            let untyped: UIView = other
            untyped.setText("x").coloredText(.red).setTextAlignment(.right).fonted(ofType: .system, size: 30, weight: .bold)
            
            for view in [typed, other] {
                XCTAssertEqual(view.getText(), "x")
                XCTAssertEqual((view as UIView).getText(), "x")
                XCTAssertEqual(view.displayedColor, .red)
                XCTAssertEqual(view.textAlignment, .right)
                XCTAssertEqual(view.displayedFont, .systemFont(ofSize: 30, weight: .bold))
            }
            
            typed.setSystemFont(with: 12)
            untyped.setSystemFont(with: 12)
            XCTAssertEqual(typed.displayedFont, .systemFont(ofSize: 12))
            XCTAssertEqual(other.displayedFont, .systemFont(ofSize: 12))
        }
        
        check(UILabel(), UILabel())
        check(UIButton(), UIButton())
        check(UITextField(), UITextField())
        check(UITextView(), UITextView())
    }
    
    @available(*, deprecated) // Covers deprecated API
    func testFittingModifiers() {
        let button = UIButton().setLinebreakMode(.byTruncatingHead).adjustedFontSizeToFitWidth()
        XCTAssertEqual(button.titleLabel?.lineBreakMode, .byTruncatingHead)
        XCTAssertEqual(button.titleLabel?.adjustsFontSizeToFitWidth, true)
        
        let label = UILabel()
        (label as UIView).setLinebreakMode(.byClipping).adjustedFontSizeToFitWidth().setNumberOfLines(4)
        XCTAssertEqual(label.lineBreakMode, .byClipping)
        XCTAssertTrue(label.adjustsFontSizeToFitWidth)
        XCTAssertEqual(label.numberOfLines, 4)
        
        XCTAssertTrue(UITextView().adjustedFontSizeToFitWidth().adjustsFontForContentSizeCategory)
    }
    
    @available(*, deprecated) // Covers deprecated API
    func testEditingModifiers() {
        let field = UITextField().setKeyboardType(.URL).correctsEnteredText(false).autoCapitilized(.words)
        let textView = UITextView()
        (textView as UIView).setKeyboardType(.URL).correctsEnteredText(false).autoCapitilized(.words)
        XCTAssertEqual(field.keyboardType, .URL)
        XCTAssertEqual(field.autocorrectionType, .no)
        XCTAssertEqual(field.autocapitalizationType, .words)
        XCTAssertEqual(textView.keyboardType, .URL)
        XCTAssertEqual(textView.autocorrectionType, .no)
        XCTAssertEqual(textView.autocapitalizationType, .words)
    }
    
    @available(*, deprecated) // Covers deprecated API
    func testImageModifiers() {
        let image = UIImage(systemName: "star")
        XCTAssertEqual(UIImageView().setImage(image: image).image, image)
        XCTAssertEqual(UIButton().setImage(image: image).image(for: .normal), image)
        
        let imageView = UIImageView()
        for view in [imageView, UIButton()] as [UIView] {
            view.setSymbol(symbolName: "star", pointSize: 9, contentMode: .center, weight: .bold, scale: .large, tintColor: .red)
            XCTAssertEqual(view.tintColor, .red)
            XCTAssertEqual(view.contentMode, .center)
        }
        XCTAssertNotNil(imageView.image)
    }
    
    @available(*, deprecated) // Covers deprecated API
    func testUntypedSingleViewModifiers() {
        let field = UITextField()
        (field as UIView).setPlaceholder("p").setSecureTextEntry()
        XCTAssertEqual((field as UIView).getPlaceholder(), "p")
        XCTAssertTrue(field.isSecureTextEntry)
        (field as UIView).attributedPlaceholder("q", attributes: nil)
        XCTAssertEqual(field.attributedPlaceholder?.string, "q")
        
        let button = UIButton()
        (button as UIView).titleColor(.green).setInsets(forContentPadding: .zero, imageTitlePadding: 5)
        XCTAssertEqual(button.titleColor(for: .normal), .green)
        XCTAssertEqual(button.titleEdgeInsets.left, 5)
    }
    
    @available(*, deprecated) // Covers deprecated API
    func testUnsupportedModifiersDoNothing() {
        let view = UIView().setText("a").setPlaceholder("b").titleColor(.red).setImage(image: nil).setNumberOfLines(2)
        XCTAssertNil(view.getText())
        XCTAssertNil(view.getPlaceholder())
    }
    
    func testCustomViewCanAdoptTheModifiers() {
        final class Badge: UIView, TextFitting {
            let label = UILabel()
            var fittingLabel: UILabel? { label }
        }
        let badge: Badge = Badge().setLinebreakMode(.byClipping)
        XCTAssertEqual(badge.label.lineBreakMode, .byClipping)
    }
}


//MARK: - Stacks
@MainActor final class StackTests: XCTestCase {
    
    func testVStackAndHStack() {
        let label = UILabel(), button = UIButton()
        let vertical: UIStackView = VStack(spacing: 8, alignment: .center, distribution: .equalSpacing) {
            label
            HStack { button }
        }
        XCTAssertEqual(vertical.axis, .vertical)
        XCTAssertEqual(vertical.spacing, 8)
        XCTAssertEqual(vertical.alignment, .center)
        XCTAssertEqual(vertical.distribution, .equalSpacing)
        XCTAssertFalse(vertical.translatesAutoresizingMaskIntoConstraints)
        XCTAssertEqual(vertical.arrangedSubviews.first, label)
        XCTAssertEqual((vertical.arrangedSubviews.last as? UIStackView)?.axis, .horizontal)
        XCTAssertEqual((vertical.arrangedSubviews.last as? UIStackView)?.arrangedSubviews, [button])
    }
    
    func testBuilderSupportsControlFlow() {
        func tags(_ flag: Bool, _ optional: UIView?) -> [Int] {
            VStack {
                if flag { tagged(1) } else { tagged(2) }
                if let optional { optional }
                for tag in 10...12 { tagged(tag) }
                [tagged(20), tagged(21)]
                if flag { tagged(30) }
            }.arrangedSubviews.map(\.tag)
        }
        XCTAssertEqual(tags(true, tagged(5)), [1, 5, 10, 11, 12, 20, 21, 30])
        XCTAssertEqual(tags(false, nil), [2, 10, 11, 12, 20, 21])
        XCTAssertTrue(VStack { }.arrangedSubviews.isEmpty)
    }
    
    func testArraysOfOneTypeKeepIt() {
        let labels = [UILabel(), UILabel()]
        let placed: [UILabel] = labels.placed(in: UIView())
        XCTAssertEqual(placed.hstacked(alignment: .fill, distribution: .fill).arrangedSubviews, labels)
    }
    
    private func tagged(_ tag: Int) -> UIView {
        let view = UIView()
        view.tag = tag
        return view
    }
}
