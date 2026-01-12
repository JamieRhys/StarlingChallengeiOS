//
//  EffectiveBalanceView.swift
//  Home
//
//  Created by Jamie-Rhys Edwards on 09/01/2026.
//

import UIKit

enum BalanceViewSize {
    case small
    case medium
    case large
}

class BalanceView: UIView {
// MARK: - Accessibiility Identifiers
    
    struct AccessibilityIdentifiers {
        static let titleLabel = "view.balance.label.title"
        static let balanceLabel = "view.balance.label.balance"
        static let stackView = "view.balance.view.stack"
    }
    
// MARK: - UI Components
    private let balanceSize: BalanceViewSize
    private let titleSize: CGFloat
    private let labelSize: CGFloat
    private let stackSpacing: CGFloat
    
    private(set) var titleLabel: UILabel = UILabel()
    private(set) var balanceLabel: UILabel = UILabel()
    private(set) var stackView: UIStackView = UIStackView()
    
// MARK: - Initialisation
    struct TitleSize {
        static let small: CGFloat = 10
        static let medium: CGFloat = 12
        static let large: CGFloat = 16
    }
    
    struct LabelSize {
        static let small: CGFloat = 20
        static let medium: CGFloat = 28
        static let large: CGFloat = 36
    }
    
    struct StackSpacing {
        static let small: CGFloat = 2
        static let medium: CGFloat = 3
        static let large: CGFloat = 4
    }
    
    
    required init?(coder: NSCoder) { fatalError("Not implemented") }
    
    init (
        testAccessibilityIdentifier: String,
        balanceSize: BalanceViewSize,
        titleText: String,
        frame: CGRect = .zero,
    ) {
        self.balanceSize = balanceSize
        self.titleSize = switch balanceSize {
            case BalanceViewSize.small: TitleSize.small
            case BalanceViewSize.medium: TitleSize.medium
            case BalanceViewSize.large: TitleSize.large
        }
        self.labelSize = switch balanceSize {
            case BalanceViewSize.small: LabelSize.small
            case BalanceViewSize.medium: LabelSize.medium
            case BalanceViewSize.large: LabelSize.large
        }
        self.stackSpacing = switch balanceSize {
            case BalanceViewSize.small: StackSpacing.small
            case BalanceViewSize.medium: StackSpacing.medium
            case BalanceViewSize.large: StackSpacing.large
        }
        self.titleLabel.text = titleText
        
        super.init(frame: frame)
        
        self.accessibilityIdentifier = testAccessibilityIdentifier
        setupViews()
        setupConstraints()
    }
    
// MARK: - Setup
    
    private func setupViews() {
        titleLabel.textColor = .white
        titleLabel.font = .systemFont(ofSize: titleSize, weight: .thin)
        titleLabel.accessibilityIdentifier = AccessibilityIdentifiers.titleLabel
        
        balanceLabel.textColor = .white
        balanceLabel.font = .systemFont(ofSize: labelSize, weight: .bold)
        balanceLabel.accessibilityIdentifier = AccessibilityIdentifiers.balanceLabel
        
        stackView.axis = .vertical
        stackView.spacing = stackSpacing
        stackView.alignment = .center
        stackView.accessibilityIdentifier = AccessibilityIdentifiers.stackView
        
        stackView.addArrangedSubview(titleLabel)
        stackView.addArrangedSubview(balanceLabel)
        self.addSubview(stackView)
    }
    
    func setupConstraints() {
        stackView.snp.makeConstraints { (make) in
            make.edges.equalToSuperview()
        }
    }
 
// MARK: - Public configuration
    
    func setBalanceText(_ text: String) {
        balanceLabel.text = text
    }
}
