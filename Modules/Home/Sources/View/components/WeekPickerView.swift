//
//  WeekPickerView.swift
//  Home
//
//  Created by Jamie-Rhys Edwards on 13/01/2026.
//

import UIKit
import SnapKit
import RxSwift
import RxCocoa

final class WeekPickerView: UIView {
    private let disposeBag = DisposeBag()
    
// MARK: - Properties
    
    var dateChanged: ControlProperty<Date> {
        return datePicker.rx.date
    }
    
// MARK: - UI Components
    
    private let datePicker: UIDatePicker = {
        let picker = UIDatePicker()
        
        picker.datePickerMode = .date
        picker.preferredDatePickerStyle = .compact
        picker.maximumDate = Date()
        
        return picker
    }()
    
    private let rangeLabel: UILabel = {
        let label = UILabel()
        
        label.font = .systemFont(ofSize: 14, weight: .semibold)
        label.textColor = .secondaryLabel
        label.textAlignment = .center
        
        return label
    }()
    
    private let stackView: UIStackView = {
        let stack = UIStackView()
        
        stack.axis = .horizontal
        stack.spacing = 8
        stack.alignment = .center
        
        return stack
    }()
    
// MARK: - Initialisation
    
    required init?(coder: NSCoder) { fatalError("Not implemented") }
    
    init(_ frame: CGRect = .zero, accessibilityIdentifier: String) {
        super.init(frame: frame)
        self.accessibilityIdentifier = accessibilityIdentifier
        setupViews()
        setupConstraints()
    }
    
// MARK: - Setup
    
    private func setupViews() {
        addSubview(stackView)
        
        stackView.addArrangedSubview(rangeLabel)
        stackView.addArrangedSubview(datePicker)
    }
    
    private func setupConstraints() {
        stackView.snp.makeConstraints { (make) in
            make.edges.equalToSuperview().inset(8)
        }
    }
    
// MARK: - Public Configuration
    
    func updateRangeText(_ text: String) {
        rangeLabel.text = text
    }
}
