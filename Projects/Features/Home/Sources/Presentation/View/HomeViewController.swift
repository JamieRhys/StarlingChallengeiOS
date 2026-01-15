//
//  HomeViewController.swift
//  Home
//
//  Created by Jamie-Rhys Edwards on 30/12/2025.
//

import UIKit
import SnapKit
import RxSwift
import RxCocoa
import OSLog

final class HomeViewController: UIViewController {
    private let viewModel: HomeViewModelProtocol
    private let disposeBag: DisposeBag
    
    weak var coordinator: HomeCoordinator?

    private let headerView = HomeHeaderView()
    private let customerGreeting = UILabel()
    private let weekPicker = WeekPickerView()
    private let transactionList = TransactionListCollectionView()
    
    required init?(coder: NSCoder) { fatalError("init?(coder:) has not been implemented.")}
    
    init(
        viewModel: HomeViewModelProtocol,
    ) {
        self.viewModel = viewModel
        self.disposeBag = DisposeBag()
        super.init(nibName: nil, bundle: nil)
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        configureBindings()
        setupUi()
        setupConstraints()
    }
    
    private func configureBindings() {
        viewModel
            .accountName
            .drive(onNext: { [weak self] accountName in
                self?.headerView.setAccountNameText(accountName)
            })
            .disposed(by: disposeBag)
        viewModel
            .customerGreeting
            .drive(onNext: { [weak self] greeting in
                self?.headerView.setCustomerGreetingText(greeting)
            })
            .disposed(by: disposeBag)
        viewModel
            .availableBalance
            .drive(onNext: { [weak self] balance in
                self?.headerView.setAvailableBalanceText(balance)
            })
            .disposed(by: disposeBag)
        viewModel
            .totalBalance
            .drive(onNext: { [weak self] balance in
                self?.headerView.setTotalBalanceText(balance)
            })
            .disposed(by: disposeBag)
        viewModel
            .tertiaryBalance
            .drive(onNext: { [weak self] balance in
                self?.headerView.setTertiaryBalance(balance)
            })
            .disposed(by: disposeBag)
        
        transactionList.bind(to: viewModel.transactionList.asObservable())
        
        headerView
            .roundUpTopUpButtonTap
            .bind(to: viewModel.topUpButtonTapTrigger)
            .disposed(by: disposeBag)
        
        weekPicker
            .dateChanged
            .bind(to: viewModel.dateSelectedTrigger)
            .disposed(by: disposeBag)
        
        viewModel
            .selectedWeekRange
            .drive(onNext: { [weak self] rangeString in
                self?.weekPicker.updateRangeText(rangeString)
            })
            .disposed(by: disposeBag)
    }
    
    private func setupUi() {
        view.addSubview(headerView)
        view.addSubview(weekPicker)
        view.addSubview(transactionList)
    }
    
    private func setupConstraints() {
        headerView.snp.makeConstraints { make in
            make.top.equalTo(view.snp.top).offset(50)
            make.leading.trailing.equalToSuperview()
        }
        
        weekPicker.snp.makeConstraints { make in
            make.top.equalTo(headerView.snp.bottom)
        }
        
        transactionList.snp.makeConstraints { make in
            make.top.equalTo(weekPicker.snp.bottom).offset(8)
            make.leading.trailing.bottom.equalToSuperview()
        }
    }
}
