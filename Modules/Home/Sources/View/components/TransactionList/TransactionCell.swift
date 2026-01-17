//
//  TransactionCell.swift
//  Home
//
//  Created by Jamie-Rhys Edwards on 13/01/2026.
//

import UIKit
import Core

class TransactionCell: UICollectionViewCell {
// MARK: - UI Components
    
    private let mainContainerStack: UIStackView = {
        let stack = UIStackView()
        
        stack.axis = .horizontal
        stack.alignment = .center
        
        return stack
    }()
    
    private let leftStack: UIStackView = {
        let stack = UIStackView()
        
        stack.axis = .vertical
        stack.alignment = .leading
        stack.spacing = 8
        
        return stack
    }()
    
    private let infoStack: UIStackView = {
        let stack = UIStackView()
        
        stack.axis = .horizontal
        stack.spacing = 4
        stack.alignment = .leading
        
        return stack
    }()
    
    private let rightStack: UIStackView = {
        let stack = UIStackView()
        
        stack.axis = .vertical
        stack.alignment = .trailing
        
        return stack
    }()
    
    private let nameLabel: UILabel = {
        let label = UILabel()
        
        label.font = .systemFont(ofSize: 16, weight: .regular)
        
        return label
    }()
    
    private let amountLabel: UILabel = {
        let label = UILabel()

        label.font = .systemFont(ofSize: 20, weight: .regular)
        
        return label
    }()
    
    private let dateLabel: UILabel = {
        let label = UILabel()
        

        label.font = .systemFont(ofSize: 8, weight: .regular)
        
        return label
    }()
    
    private let separatorLabel: UILabel = {
        let label = UILabel()
        
        label.text = "|"
        label.font = .systemFont(ofSize: 8, weight: .regular)
        
        return label
    }()
    
    private let spendingCategoryLabel: UILabel = {
        let label = UILabel()
        
        label.font = .systemFont(ofSize: 8, weight: .regular)
        
        return label
    }()
    
    private var direction: DirectionType = .OUT
    
    private var status: StatusType = .PENDING
    
// MARK: - Initialisation
    
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
    
    override init(frame: CGRect = .zero) {
        super.init(frame: frame)
        setupUI()
        setupConstraints()
    }
    
// MARK: - Setup
    
    private func setupUI() {
        changeAmountLabelColor()
        leftStack.addArrangedSubview(nameLabel)
        rightStack.addArrangedSubview(amountLabel)
        
        infoStack.addArrangedSubview(dateLabel)
        infoStack.addArrangedSubview(separatorLabel)
        infoStack.addArrangedSubview(spendingCategoryLabel)
        
        leftStack.addArrangedSubview(infoStack)
        
        mainContainerStack.addArrangedSubview(leftStack)
        mainContainerStack.addArrangedSubview(rightStack)
        
        contentView.addSubview(mainContainerStack)
    }
    
    private func setupConstraints() {
        mainContainerStack.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(UIEdgeInsets(
                top: 16,
                left: 16,
                bottom: 16,
                right: 16
            ))
        }
    }
    
    private func changeAmountLabelColor() {
        amountLabel.textColor = switch status {
            case .PENDING: UIColor.yellow
            case .DECLINED: UIColor.red
            case .SETTLED: UIColor.green
            default: UIColor.white
        }
    }
    
// MARK: - Public configuration
    
    func configure(with transactionItem: TransactionItem) {
        nameLabel.text = transactionItem.name
        amountLabel.text = transactionItem.amount
        dateLabel.text = transactionItem.transactionTime
        spendingCategoryLabel.text = transactionItem.spendingCategory
        direction = transactionItem.direction
        status = transactionItem.status
        changeAmountLabelColor()
    }
}
