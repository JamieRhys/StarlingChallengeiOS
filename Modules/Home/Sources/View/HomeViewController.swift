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
// MARK: - Properties
    
    private let viewModel: HomeViewModelProtocol
    private let disposeBag: DisposeBag
    
    weak var coordinator: HomeCoordinator?
    
// MARK: - UI Components

    private let headerView = HomeHeaderView()
    private let weekPicker = WeekPickerView()
    private let transactionList = TransactionListCollectionView()
    
    private var failureAlertDismissButton: UIAlertAction!
    private let failureAlert: UIAlertController = {
        let alert = UIAlertController(
            title: "Oops, something went wrong",
            message: "",
            preferredStyle: .alert
        )
        return alert
    }()
    private var createNewGoalAlertDismissButton: UIAlertAction!
    private var createNewGoalAlertYesButton: UIAlertAction!
    private let createNewGoalAlert: UIAlertController = {
        let alert = UIAlertController(
            title: "No saving goal found",
            message: "Would you like to create a new goal?",
            preferredStyle: .alert
        )
        return alert
    }()
    
// MARK: - Initialisation
    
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
    
// MARK: - Setup
    
    private func setupUi() {
        view.addSubview(headerView)
        view.addSubview(weekPicker)
        view.addSubview(transactionList)
        
        setupAlerts()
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
    
    private func setupAlerts() {
        createNewGoalAlertDismissButton = UIAlertAction(
            title: "No",
            style: .cancel,
            handler: { _ in self.createNewGoalAlert.dismiss(animated: true) }
        )
        createNewGoalAlertYesButton = UIAlertAction(
            title: "Yes",
            style: .default,
            handler: { _ in self.viewModel.createNewGoalButtonTapTrigger.accept(()) }
        )
        
        // Add the above actions buttons to the create new goal alert dialog
        createNewGoalAlert.addAction(createNewGoalAlertDismissButton)
        createNewGoalAlert.addAction(createNewGoalAlertYesButton)
        
        failureAlertDismissButton = UIAlertAction(
            title: "Quit App",
            style: .default,
            handler: { _ in self.viewModel.quitAppButtonTapTrigger.accept(()) }
        )
        
        // Add the action button to the failure alert dialog
        failureAlert.addAction(failureAlertDismissButton)
    }
    
// MARK: - Binding Configuration
    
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
        
        viewModel
            .errorDescription
            .drive(onNext: { [weak self] description in
                self?.failureAlert.message = description
            })
            .disposed(by: disposeBag)
        
        configureAlertBindings()
    }
    
    private func configureAlertBindings() {
        viewModel
            .showErrorAlert
            .drive(onNext: { [weak self] show in
                // Unwrap self safely
                guard let self = self else { return }
                
                if show { self.present(self.failureAlert, animated: true) }
            })
            .disposed(by: disposeBag)
        
        viewModel
            .showCreateGoalAlert
            .drive(onNext: { [weak self] show in
                // Unwrap self safely
                guard let self = self else { return }
                
                if show { self.present(self.createNewGoalAlert, animated: true) }
            })
            .disposed(by: disposeBag)
    }
}
