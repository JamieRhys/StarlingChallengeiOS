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

enum TertiaryBalanceType {
    case pending(String)
    case roundUp(String)
}

final class HomeViewModel {
    private let repository: HomeRepositoryProtocol!
    private let disposeBag: DisposeBag!
    
    private struct ViewState {
        let showErrorAlert = BehaviorRelay<Bool>(value: false)
        let errorDescription = BehaviorRelay<String?>(value: nil)
        let accountName = BehaviorRelay<String>(value: "Loading...")
        let customerGreeting = BehaviorRelay<String>(value: "Loading...")
        let availableBalance = BehaviorRelay<String>(value: "Loading...")
        let totalBalance = BehaviorRelay<String>(value: "Loading...")
        let tertiaryBalance = BehaviorRelay<TertiaryBalanceType>(value: .pending("Loading..."))
        let transactionList = BehaviorRelay<[TransactionItem]>(value: [])
        let dateSelected = PublishRelay<Date>()
        let selectedWeekRange = BehaviorRelay<String>(value: "")
    }
    
    private let viewState = ViewState()
    private let topUpButtonTrigger = PublishRelay<Void>()
    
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
                self?.topUpButtonTap()
            })
            .disposed(by: disposeBag)
        
        viewState
            .dateSelected
            .map { [weak self] range in
                self?.calculateTransactionRange(from: range)
            }
            .compactMap { $0 } // Remove any optionals.
            .subscribe(onNext: { [weak self] range in
                Task {
                    // Update the selectedWeekRange label
                    self?.viewState.selectedWeekRange.accept(self?.formatRangeForDisplay(from: range) ?? "")
                    
                    // Request a fresh batch of data for the selected week.
                    await self?.repository.fetchSettledTransactionsBetween(minDate: range.minDate, maxDate: range.maxDate) { result in
                        switch result {
                            case .success(let transactions):
                                self?.viewState.transactionList.accept(transactions.map { item in
                                    item.convertToTransactionItem()
                                })
                                
                                // Also check if there is a round up amount present within the transaction list.
                                self?.updateTertiaryBalance(feedItems: transactions)
                            case .failure(let error):
                                self?.viewState.errorDescription.accept("\(error.localizedDescription)")
                                self?.viewState.showErrorAlert.accept(true)
                        }
                    }
                }
            })
            .disposed(by: disposeBag)
    }
    
    private func loadData() {
        Task {
            await repository.fetchAccountHolder { result in
                switch result {
                    case .success(let accountHolder):
                        self.viewState.customerGreeting.accept("Hello \(accountHolder.firstName)")
                        self.viewState.accountName.accept(accountHolder.account.name)
                        self.viewState.availableBalance.accept(accountHolder.account.balance.effectiveBalance.formattedBalance)
                        self.viewState.totalBalance.accept(accountHolder.account.balance.clearedBalance.formattedBalance)
                        
                        // Convert the transaction list to an array of TransactionItems and publish to list view.
                        self.viewState.transactionList.accept(accountHolder.account.feed.map { item in item.convertToTransactionItem() })
                        
                        // Initially set the tertiary balance to the pending amount (even if zero).
                        self.viewState.tertiaryBalance.accept(.pending(accountHolder.account.balance.pendingTransactions.formattedBalance))
                        
                        // Calculate and update the tertiary balance if there is a round up amount present.
                        self.updateTertiaryBalance(feedItems: accountHolder.account.feed)
                    case .failure(let error):
                        self.viewState.errorDescription.accept("\(error.localizedDescription)")
                        self.viewState.showErrorAlert.accept(true)
                }
            }
        }
    }
    
    private func topUpButtonTap() {
        Logger.statistics.debug("Round Up button tapped.")
    }
    
    private func updateTertiaryBalance(feedItems: [FeedItem]) {
        // Calculates the round up amount (if present). Zero if not.
        let roundUpAmount = CurrencyAndAmount.roundUpAmount(feedItems: feedItems)
        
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
    
    private func formatRangeForDisplay(from dateRange: TransactionDateRange) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "d MMM"
        
        return "\(formatter.string(from: dateRange.minDate)) - \(formatter.string(from: dateRange.maxDate))"
    }
}

extension HomeViewModel: HomeViewModelProtocol {
    var showErrorAlert: Driver<Bool> { viewState.showErrorAlert.asDriver() }
    var errorDescription: Driver<String?> { viewState.errorDescription.asDriver() }
    var accountName: Driver<String> { viewState.accountName.asDriver() }
    var customerGreeting: Driver<String> { viewState.customerGreeting.asDriver() }
    var availableBalance: Driver<String> { viewState.availableBalance.asDriver() }
    var totalBalance: Driver<String> { viewState.totalBalance.asDriver() }
    var tertiaryBalance: Driver<TertiaryBalanceType> { viewState.tertiaryBalance.asDriver() }
    var transactionList: Driver<[TransactionItem]> { viewState.transactionList.asDriver() }
    var selectedWeekRange: Driver<String> { viewState.selectedWeekRange.asDriver() }
    var topUpButtonTapTrigger: PublishRelay<Void> { topUpButtonTrigger }
    var dateSelectedTrigger: PublishRelay<Date> { viewState.dateSelected }
}
