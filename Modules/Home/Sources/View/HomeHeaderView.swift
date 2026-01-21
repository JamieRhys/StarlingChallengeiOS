//
//  HomeHeaderView.swift
//  Home
//
//  Created by Jamie-Rhys Edwards on 06/01/2026.
//

import UIKit
import SnapKit
import RxCocoa

final class HomeHeaderView: UIView {
    // MARK: - Accessibility Identifiers
    struct AccessibilityIdentifiers {
        private static let base: String = "home.header.view"
        static let customerGreeting: String = "\(base).customerGreeting"
        static let accountName: String = "\(base).home.header.view.accountName"
        static let availableBalance: String = "\(base).availableBalance"
        static let totalBalance: String = "\(base).totalBalance"
        static let pendingTransactions: String = "\(base).pendingTransactions"
        static let roundUpAmount: String = "\(base).roundUpAmount"
    }
    
    // MARK: - UI Components
    private let cardContainer: UIView = {
        let view = UIView()
        view.backgroundColor = .systemBlue
        view.layer.cornerRadius = 20
        // Adding a subtle shadow
        view.layer.shadowColor = UIColor.black.cgColor
        view.layer.shadowOpacity = 0.15
        view.layer.shadowOffset = CGSize(width: 0, height: 4)
        view.layer.shadowRadius = 10
        return view
    }()
    
    private let contentStackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 8
        stack.alignment = .fill
        return stack
    }()
    
    private let customerGreeting: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 18, weight: .medium)
        label.textColor = .white.withAlphaComponent(0.8)
        label.accessibilityIdentifier = AccessibilityIdentifiers.customerGreeting
        return label
    }()
    
    private let accountName: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14, weight: .regular)
        label.textColor = .white.withAlphaComponent(0.6)
        label.accessibilityIdentifier = AccessibilityIdentifiers.accountName
        return label
    }()
    
    private let availableBalance: BalanceView = {
        return BalanceView(
            testAccessibilityIdentifier: AccessibilityIdentifiers.availableBalance,
            balanceSize: BalanceViewSize.large,
            titleText: "Available Balance",
        )
    }()
    
    private let hSeparator: UIView = {
        let view = UIView()
        
        view.backgroundColor = .white.withAlphaComponent(0.25)
        
        return view
    }()
    
    private let auxilaryBalanceContainer: UIStackView = {
        let stack = UIStackView()
        
        stack.axis = .horizontal
        stack.spacing = 4
        stack.distribution = .fillEqually
        
        return stack
    }()
    
    private let totalBalance: BalanceView = {
        return BalanceView(
            testAccessibilityIdentifier: AccessibilityIdentifiers.totalBalance,
            balanceSize: BalanceViewSize.small,
            titleText: "Total Balance"
        )
    }()
    
    private let pendingTransactions: BalanceView = {
        let view = BalanceView(
            testAccessibilityIdentifier: AccessibilityIdentifiers.pendingTransactions,
            balanceSize: BalanceViewSize.small,
            titleText: "Pending Amount"
        )
        
        // Set the initial value to hidden.
        view.isHidden = true
        
        return view
    }()
    
    private let roundUpAmount: RoundUpView = {
        let view = RoundUpView(
            testAccessibilityIdentifier: AccessibilityIdentifiers.roundUpAmount
        )
        
        // Set the initial value to hidden.
        view.isHidden = true
        
        return view
    }()
    
    // MARK: - Initialisation
    init(_ frame: CGRect = .zero, accessibilityIdentifier: String) {
        super.init(frame: frame)
        self.accessibilityIdentifier = accessibilityIdentifier
        setupViews()
        setupConstraints()
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    // MARK: - Setup
    private func setupViews() {
        addSubview(cardContainer)
        cardContainer.addSubview(contentStackView)
        
        contentStackView.addArrangedSubview(customerGreeting)
        contentStackView.addArrangedSubview(accountName)
        // Add a little extra space before the balance
        contentStackView.setCustomSpacing(20, after: accountName)
        
        contentStackView.addArrangedSubview(availableBalance)
        
        contentStackView.addArrangedSubview(hSeparator)
        
        auxilaryBalanceContainer.addArrangedSubview(totalBalance)
        auxilaryBalanceContainer.addArrangedSubview(pendingTransactions)
        auxilaryBalanceContainer.addArrangedSubview(roundUpAmount)
        contentStackView.addArrangedSubview(auxilaryBalanceContainer)
    }
    
    private func setupConstraints() {
        cardContainer.snp.makeConstraints { make in
            // This pins the card to the edges of the HeaderView.
            // IMPORTANT: Pinning top AND bottom allows the card to push the HeaderView's height.
            make.top.bottom.equalToSuperview().inset(16)
            make.leading.trailing.equalToSuperview().inset(16)
        }
        
        contentStackView.snp.makeConstraints { make in
            // Pinning the stack to the card's edges defines the card's height.
            make.edges.equalToSuperview().inset(24)
        }
        
        hSeparator.snp.makeConstraints { make in
            // 1pt thickness
            make.height.equalTo(1)
            
            make.leading.trailing.equalToSuperview()
        }
    }
    
    // MARK: - Public Configuration
    
    func setCustomerGreetingText(_ text: String) {
        customerGreeting.text = text
    }
    
    func setAccountNameText(_ text: String) {
        accountName.text = text
    }
    
    func setAvailableBalanceText(_ text: String) {
        availableBalance.setBalanceText(text)
    }
    
    func setTotalBalanceText(_ text: String) {
        totalBalance.setBalanceText(text)
    }
    
    func setPendingTransactionsText(_ text: String) {
        pendingTransactions.setBalanceText(text)
    }
    
    func setRoundUpAmountText(_ text: String) {
        roundUpAmount.setBalanceText(text)
    }
    
    func setTertiaryBalance(_ balanceType: TertiaryBalanceType) {
        switch balanceType {
            case .pending(let balance):
                setPendingTransactionsText(balance)
                showPendingTransactions()
            case .roundUp(let balance):
                setRoundUpAmountText(balance)
                showRoundUpAmount()
        }
    }
    
    private func showPendingTransactions() {
        pendingTransactions.isHidden = false
        roundUpAmount.isHidden = true
    }
    
    private func showRoundUpAmount() {
        roundUpAmount.isHidden = false
        pendingTransactions.isHidden = true
    }
    
    var roundUpTopUpButtonTap: ControlEvent<Void> {
        return roundUpAmount.topUpTap
    }
}
