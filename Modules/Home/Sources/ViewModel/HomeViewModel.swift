//
//  HomeViewModel.swift
//  Home
//
//  Created by Jamie-Rhys Edwards on 30/12/2025.
//

import Foundation
import OSLog
import RxCocoa
import RxSwift
import Core

enum TertiaryBalanceType: Equatable {
    case pending(String)
    case roundUp(String)
    
    static func ==(lhs: TertiaryBalanceType, rhs: TertiaryBalanceType) -> Bool {
        switch(lhs, rhs) {
            case (.pending(let a), .pending(let b)) where a == b: return true
            case (.roundUp(let a), .roundUp(let b)) where a == b: return true
            default: return false
        }
    }
}

enum AlertDialogType: Equatable {
    case none
    case createGoal
    case transferComplete(sendAmount: String, goalName: String, totalAmount: String)
    case sendRoundUp(amount: String, goalName: String)
    case failureAlert(String)
    
    static func ==(lhs: AlertDialogType, rhs: AlertDialogType) -> Bool {
        switch (lhs, rhs) {
            case (.none, .none): return true
            case (.createGoal, .createGoal): return true
            case (.sendRoundUp(let a, let aName), .sendRoundUp(let b, let bName)) where a == b && aName == bName: return true
            case (.transferComplete(let a, let aName, let aTotal), .transferComplete(let b, let bName, let bTotal)) where a == b && aName == bName && aTotal == bTotal: return true
            case (.failureAlert(let a), .failureAlert(let b)) where a == b: return true
            default: return false
        }
    }
}

final class HomeViewModel {
    private let repository: HomeRepositoryProtocol!
    private let disposeBag: DisposeBag!
    
    private struct ViewState {
        let showAlert = BehaviorRelay<AlertDialogType>(value: .none)
        let accountName = BehaviorRelay<String>(value: "Loading...")
        let customerGreeting = BehaviorRelay<String>(value: "Loading...")
        let availableBalance = BehaviorRelay<String>(value: "Loading...")
        let totalBalance = BehaviorRelay<String>(value: "Loading...")
        let tertiaryBalance = BehaviorRelay<TertiaryBalanceType>(value: .pending("Loading..."))
        let transactionList = BehaviorRelay<[TransactionItem]>(value: [])
        let dateSelected = PublishRelay<Date>()
        let selectedWeekRange = BehaviorRelay<String>(value: "")
        let isRefreshing = BehaviorRelay<Bool>(value: false)
    }
    
    private let viewState = ViewState()
    private let topUpButtonTrigger = PublishRelay<Void>()
    private let quitAppButtonTrigger = PublishRelay<Void>()
    private let createNewGoalButtonTrigger = PublishRelay<Void>()
    private let sendRoundUpButtonTrigger = PublishRelay<Void>()
    private let refreshTransactionsListTrigger = PublishRelay<Void>()
    
    private var roundUpAmount: CurrencyAndAmount = CurrencyAndAmount(currency: CurrencyType.GBP, minorUnits: 0)
    private var selectedDateRange = TransactionDateRange(minDate: Date(), maxDate: Date())
    
    init(
        repository: HomeRepositoryProtocol,
    ) {
        self.repository = repository
        self.disposeBag = DisposeBag()
        setupBindings()
        loadData()
    }
    
    private func setupBindings() {
        topUpButtonTrigger
            .subscribe(onNext: { [weak self] in
                self?.onTopUpButtonTap()
            })
            .disposed(by: disposeBag)
        
        quitAppButtonTrigger
            .subscribe(onNext: { [weak self] in
                self?.onQuitAppButtonTap()
            })
            .disposed(by: disposeBag)
        
        createNewGoalButtonTrigger
            .subscribe(onNext: { [weak self] in
                self?.onCreateNewGoalButtonTap()
            })
            .disposed(by: disposeBag)
        
        sendRoundUpButtonTrigger
            .subscribe(onNext: { [weak self] in
                self?.onSendRoundUpButtonTap()
            })
            .disposed(by: disposeBag)
        
        refreshTransactionsListTrigger
            .subscribe(onNext: { [weak self] in
                self?.onPulldownToRefresh()
            })
            .disposed(by: disposeBag)
        
        viewState
            .dateSelected
            .map { [weak self] range in
                self?.calculateTransactionRange(from: range)
            }
            .compactMap { $0 } // Remove any optionals.
            .subscribe(onNext: { [weak self] range in
                guard let self = self else { return }
                        
                // Update the UI
                self.viewState.selectedWeekRange.accept(self.formatRangeForDisplay(from: range))
                
                // Fetch the new transaction data using the new date range.
                Task {
                    do {
                        self.selectedDateRange = range
                        
                        let transactions = try await self.refreshTransactionsList()
                        
                        // Update the round up label if there are any eligible transactions available.
                        self.updateTertiaryBalance(feedItems: transactions)
                        
                    } catch let error {
                        self.viewState.showAlert.accept(.failureAlert(error.localizedDescription))
                    }
                }
            })
            .disposed(by: disposeBag)
    }
    
    private func loadData() {
        Task {
            do {
                // Try to get the account holder data
                let accountHolder = try await repository.fetchAccountHolder()
                
                // If we're successful (haven't thrown an error), update the UI.
                viewState.customerGreeting.accept("Hello \(accountHolder.firstName)")
                viewState.accountName.accept(accountHolder.account.name)
                viewState.availableBalance.accept(accountHolder.account.balance.effectiveBalance.formattedBalance)
                viewState.totalBalance.accept(accountHolder.account.balance.clearedBalance.formattedBalance)
                
                // Initially set the tertiary balance to the pending amount (even if zero).
                viewState.tertiaryBalance.accept(.pending(accountHolder.account.balance.pendingTransactions.formattedBalance))
                
                // Calculate and update the tertiary balance if there is a round up amount present.
                updateTertiaryBalance(feedItems: accountHolder.account.feed)
                
                // Convert the transaction list to an array of TransactionItems and publish to list view.
                viewState.transactionList.accept(accountHolder.account.feed.map { item in item.convertToTransactionItem() })
            } catch let error as RepositoryErrors {
                viewState.showAlert.accept(.failureAlert(error.localizedDescription))
            }
        }
    }
    
    private func refreshTransactionsList() async throws -> [FeedItem] {
        let transactions = try await self.repository.fetchSettledTransactionsBetween(
            minDate: self.selectedDateRange.minDate,
            maxDate: self.selectedDateRange.maxDate
        )
        
        // Map to UI items and update the list
        self.viewState.transactionList.accept(transactions.map { item in item.convertToTransactionItem() })
        
        return transactions
    }
    
    private func updateTertiaryBalance(feedItems: [FeedItem]) {
        // Calculates the round up amount (if present). Zero if not.
        roundUpAmount = CurrencyAndAmount.roundUpAmount(feedItems: feedItems)
        
        // If the amount is greater than 0, change the tertiary balance text to show the amount.
        if roundUpAmount.minorUnits > 0 {
            self.viewState.tertiaryBalance.accept(.roundUp(roundUpAmount.formattedBalance))
        }
    }
    
    private func calculateTransactionRange(from date: Date) -> TransactionDateRange {
        let calendar = Calendar.current
        let now = Date()
        
        // Get the start of the week whilst respecting the user's locale - Sunday or Monday
        let startOfWeek = calendar.dateInterval(of: .weekOfYear, for: date)?.start ?? date
        
        // Calculate the actual end of week. This might be a future date.
        let actualEndOfWeek = calendar.date(byAdding: .day, value: 6, to: startOfWeek) ?? now
        
        // Check if end of week is in the future, if it is, clamp it to current date.
        let endOfWeek = min(actualEndOfWeek, now)
        
        return TransactionDateRange(minDate: startOfWeek, maxDate: endOfWeek)
    }
    
    // TODO: move into an extension for TransactionDateRange.
    private func formatRangeForDisplay(from dateRange: TransactionDateRange) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "d MMM"
        
        return "\(formatter.string(from: dateRange.minDate)) - \(formatter.string(from: dateRange.maxDate))"
    }
    
// MARK: - On Tap Handlers
    
    private func onTopUpButtonTap() {
        Logger.statistics.debug("Round Up button tapped.")
        
        Task {
            do {
                let savingsGoal = try await repository.fetchSavingsGoal()
                
                Logger.statistics.debug("Goal found: \(savingsGoal.name)")
                
                viewState.showAlert.accept(
                    .sendRoundUp(
                        amount: roundUpAmount.formattedBalance,
                        goalName: savingsGoal.name,
                    )
                )
            } catch let error as RepositoryErrors {
                switch error {
                    case .missingAccountInformationError:
                        Logger.statistics.debug("Goal non-existant, needs to be created")
                        
                        // Request authorisation to create a new space.
                        viewState.showAlert.accept(.createGoal)
                    default:
                        Logger.statistics.error("Error caught: \(error.localizedDescription)")
                }
                
            }
        }
    }
    
    private func onQuitAppButtonTap() {
        // Note: No data will be written when this executes. We do not want the app
        // to continue when the user is unable to access the data. This is fine for
        // a demo app such as this, however, in a production app a way would need to be
        // made in order to gracefully recover from the error.
        exit(0)
    }
    
    private func onCreateNewGoalButtonTap() {
        Logger.statistics.debug("Create new goal button tapped")
        
        Task {
            do {
                let savingsGoal = try await repository.createSavingsGoal()
                
                Logger.statistics.debug("amount: \(roundUpAmount.formattedBalance)")
                
                viewState.showAlert.accept(
                    .sendRoundUp(
                        amount: roundUpAmount.formattedBalance,
                        goalName: savingsGoal.name
                    )
                )
            } catch let error as RepositoryErrors {
                viewState.showAlert.accept(.failureAlert(error.localizedDescription))
            }
        }
    }
    
    private func onSendRoundUpButtonTap() {
        Logger.statistics.debug("Send Round up button tapped")
        
        Task {
            do {
                let result = try await repository.sendToSavingsGoal(amount: roundUpAmount)
                
                if result {
                    let savingsGoal = try await repository.fetchSavingsGoal()
                    
                    Logger.statistics.info("Successfully sent the amount of \(roundUpAmount.formattedBalance) to \(savingsGoal.name). There is now a total of \(savingsGoal.totalSaved.formattedBalance).")
                    
                    viewState.showAlert.accept(
                        .transferComplete(
                            sendAmount: roundUpAmount.formattedBalance,
                            goalName: savingsGoal.name,
                            totalAmount: savingsGoal.totalSaved.formattedBalance,
                        )
                    )
                } else {
                    Logger.statistics.warning("Unable to send the amount of \(self.roundUpAmount.formattedBalance) to the space.")
                    viewState.showAlert.accept(.failureAlert("Unable to send the amount of \(self.roundUpAmount.formattedBalance) to the space."))
                }
            } catch let error as RepositoryErrors {
                viewState.showAlert.accept(.failureAlert(error.localizedDescription))
            }
        }
    }
    
    private func onPulldownToRefresh() {
        viewState.isRefreshing.accept(true)
        
        Task {
            defer { viewState.isRefreshing.accept(false) } // To ensure that the refresh stops even on error.
            
            do {
                let _ = try await refreshTransactionsList()
                
            }
        }
    }
}

extension HomeViewModel: HomeViewModelProtocol {
    var showAlert: Driver<AlertDialogType> { viewState.showAlert.asDriver() }

    var accountName: Driver<String> { viewState.accountName.asDriver() }
    var customerGreeting: Driver<String> { viewState.customerGreeting.asDriver() }
    var availableBalance: Driver<String> { viewState.availableBalance.asDriver() }
    var totalBalance: Driver<String> { viewState.totalBalance.asDriver() }
    var tertiaryBalance: Driver<TertiaryBalanceType> { viewState.tertiaryBalance.asDriver() }
    var transactionList: Driver<[TransactionItem]> { viewState.transactionList.asDriver() }
    var selectedWeekRange: Driver<String> { viewState.selectedWeekRange.asDriver() }
    var isRefreshing: Driver<Bool> { viewState.isRefreshing.asDriver() }
    
    var topUpButtonTapTrigger: PublishRelay<Void> { topUpButtonTrigger }
    var quitAppButtonTapTrigger: PublishRelay<Void> { quitAppButtonTrigger }
    var createNewGoalButtonTapTrigger: PublishRelay<Void> { createNewGoalButtonTrigger }
    var sendRoundUpButtonTapTrigger: PublishRelay<Void> { sendRoundUpButtonTrigger }
    var dateSelectedTrigger: PublishRelay<Date> { viewState.dateSelected }
    var refreshTransactionsListPullTrigger: PublishRelay<Void> { refreshTransactionsListTrigger }
}
