//
//  RoundUpView.swift
//  Home
//
//  Created by Jamie-Rhys Edwards on 12/01/2026.
//

import UIKit
import RxCocoa

class RoundUpView: UIView {
// MARK: - Accessibility Identifiers
    
    struct AccessibilityIdentifiers {
        private static let base = "view.roundup"
        static let balance = "\(base).balance"
        static let topUpButton = "\(base).button.topup"
    }
    
// MARK: - UI Components
    
    private(set) var balanceView: BalanceView = {
        return BalanceView(
            testAccessibilityIdentifier: AccessibilityIdentifiers.balance,
            balanceSize: .small,
            titleText: "Round Up"
        )
    }()
    
    private(set) var topUpButton: UIButton = {
        let button = UIButton()
        
        button.accessibilityIdentifier = AccessibilityIdentifiers.topUpButton
        button.setTitle("Top Up", for: .normal)
        button.backgroundColor = .systemGreen
        button.layer.cornerRadius = 8

        return button
    }()
    
    // The RxSwift way of adding a tap callback to a button.
    var topUpTap: ControlEvent<Void> {
        return topUpButton.rx.tap
    }
    
    private(set) var stackView: UIStackView = {
        let stack = UIStackView()
        
        stack.axis = .horizontal
        stack.spacing = 8
        stack.alignment = .center
        
        return stack
    }()
    
// MARK: - Initialisation
    
    required init?(coder: NSCoder) { fatalError("Not implemented") }
    
    init(
        testAccessibilityIdentifier: String,
        frame: CGRect = .zero
    ) {
        super.init(frame: frame)
        
        self.accessibilityIdentifier = testAccessibilityIdentifier
        setupViews()
        setupConstraints()
    }
    
// MARK: - Setup
    
    private func setupViews() {
        stackView.addArrangedSubview(balanceView)
        stackView.addArrangedSubview(topUpButton)
        
        self.addSubview(stackView)
    }
    
    private func setupConstraints() {
        stackView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        topUpButton.snp.makeConstraints { make in
            make.width.equalTo(80)
        }
    }
    
// MARK: - Public configuration
    
    func setBalanceText(_ text: String) {
        balanceView.setBalanceText(text)
    }
}
