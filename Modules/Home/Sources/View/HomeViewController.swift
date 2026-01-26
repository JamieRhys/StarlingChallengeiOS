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
// MARK: - Accessibility Identifiers
    
    public struct AccessibilityIdentifiers {
        private static let base = "HomeViewController"
        
        public static let headerView = "\(base).view.header"
        public static let weekPicker = "\(base).view.weekPicker"
        public static let transactionList = "\(base).view.transactionList"
        
        public static let failureAlert = "\(base).alert.failure"
        public static let createNewGoalAlert = "\(base).alert.createNewGoal"
        public static let sendRoundUpAlert = "\(base).alert.sendRoundUp"
        public static let topUpConfirmationAlert = "\(base).alert.topUpConfirmation"
        
        public static let failureAlertDismissButton = "\(failureAlert).button.dismiss"
        public static let createNewGoalAlertDismissButton = "\(createNewGoalAlert).button.dismiss"
        public static let createNewGoalAlertYesButton = "\(createNewGoalAlert).button.yes"
        public static let sendRoundUpAlertDismissButton = "\(sendRoundUpAlert).button.dismiss"
        public static let sendRoundUpAlertYesButton = "\(sendRoundUpAlert).button.yes"
        public static let topUpConfirmationDismissButton = "\(topUpConfirmationAlert).button.dismiss"
    }
    
    
// MARK: - Properties
    
    private let viewModel: HomeViewModelProtocol
    private let disposeBag: DisposeBag
    
    weak var coordinator: HomeCoordinator?
    
// MARK: - UI Components

    private let headerView = HomeHeaderView(accessibilityIdentifier: AccessibilityIdentifiers.headerView)
    private let weekPicker = WeekPickerView(accessibilityIdentifier: AccessibilityIdentifiers.weekPicker)
    private let transactionList = TransactionListCollectionView(accessibilityIdentifier: AccessibilityIdentifiers.transactionList)
    
    private var failureAlertDismissButton: UIAlertAction!
    private let failureAlert: UIAlertController = {
        let alert = UIAlertController(
            title: "Oops, something went wrong",
            message: "",
            preferredStyle: .alert
        )
        
        alert.view.accessibilityIdentifier = AccessibilityIdentifiers.failureAlert
        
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
        
        alert.view.accessibilityIdentifier = AccessibilityIdentifiers.createNewGoalAlert
        
        return alert
    }()
    private var sendRoundUpAlertDismissButton: UIAlertAction!
    private var sendRoundUpAlertYesButton: UIAlertAction!
    private let sendRoundUpAlert: UIAlertController = {
        let alert = UIAlertController(
            title: "Round up available",
            message: "",
            preferredStyle: .alert
        )
        
        alert.view.accessibilityIdentifier = AccessibilityIdentifiers.sendRoundUpAlert
        
        return alert
    }()
    private var topUpConfirmationDismissButton: UIAlertAction!
    private let topUpConfirmationAlert: UIAlertController = {
        let alert = UIAlertController(
            title: "Top up successful!",
            message: "",
            preferredStyle: .alert
        )
        
        alert.view.accessibilityIdentifier = AccessibilityIdentifiers.topUpConfirmationAlert
        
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
        createNewGoalAlertDismissButton.accessibilityIdentifier = AccessibilityIdentifiers.createNewGoalAlertDismissButton
        
        createNewGoalAlertYesButton = UIAlertAction(
            title: "Yes",
            style: .default,
            handler: { _ in self.viewModel.createNewGoalButtonTapTrigger.accept(()) }
        )
        createNewGoalAlertYesButton.accessibilityIdentifier = AccessibilityIdentifiers.createNewGoalAlertYesButton
        
        // Add the above actions buttons to the create new goal alert dialog
        createNewGoalAlert.addAction(createNewGoalAlertDismissButton)
        createNewGoalAlert.addAction(createNewGoalAlertYesButton)
        
        failureAlertDismissButton = UIAlertAction(
            title: "Quit App",
            style: .default,
            handler: { _ in self.viewModel.quitAppButtonTapTrigger.accept(()) }
        )
        failureAlertDismissButton.accessibilityIdentifier = AccessibilityIdentifiers.failureAlertDismissButton
        
        // Add the action button to the failure alert dialog
        failureAlert.addAction(failureAlertDismissButton)
        
        sendRoundUpAlertDismissButton = UIAlertAction(
            title: "No",
            style: .cancel,
            handler: { _ in self.sendRoundUpAlert.dismiss(animated: true) }
        )
        sendRoundUpAlertDismissButton.accessibilityIdentifier = AccessibilityIdentifiers.sendRoundUpAlertDismissButton
        sendRoundUpAlertYesButton = UIAlertAction(
            title: "Yes",
            style: .default,
            handler: { _ in self.viewModel.sendRoundUpButtonTapTrigger.accept(()) }
        )
        sendRoundUpAlertYesButton.accessibilityIdentifier = AccessibilityIdentifiers.sendRoundUpAlertYesButton
        
        // Add the above actions buttons to the send round up alert dialog
        sendRoundUpAlert.addAction(sendRoundUpAlertDismissButton)
        sendRoundUpAlert.addAction(sendRoundUpAlertYesButton)
        
        topUpConfirmationDismissButton = UIAlertAction(
            title: "OK",
            style: .default,
            handler: { _ in self.topUpConfirmationAlert.dismiss(animated: true) }
        )
        topUpConfirmationAlert.addAction(topUpConfirmationDismissButton)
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
        
        viewModel
            .showAlert
            .drive(onNext: { [weak self] alert in
                // Safely unwrap self
                guard let self else { return }
                
                switch alert {
                    case .createGoal:
                        self.present(self.createNewGoalAlert, animated: true)
                    case .sendRoundUp(let amount, let goalName):
                        self.sendRoundUpAlert.message = "Would you like to send \(amount) to \(goalName)?"
                        self.present(self.sendRoundUpAlert, animated: true)
                    case .transferComplete(let sendAmount, let goalName, let totalAmount):
                        self.topUpConfirmationAlert.message = "Successfully sent the amount of \(sendAmount) to \(goalName). There is now a total of \(totalAmount)."
                        self.present(self.topUpConfirmationAlert, animated: true)
                    case .failureAlert(let description):
                        self.failureAlert.message = description
                        self.present(self.failureAlert, animated: true)
                    default: break
                }
            })
            .disposed(by: disposeBag)
        
        viewModel
            .isRefreshing
            .drive(transactionList.refreshControl.rx.isRefreshing)
            .disposed(by: disposeBag)
        
        bindTriggers()
    }
    
    private func bindTriggers() {
        transactionList.bind(to: viewModel.transactionList.asObservable())
        transactionList
            .refreshPull
            .bind(to: viewModel.refreshTransactionsListPullTrigger)
            .disposed(by: disposeBag)
        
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
}
