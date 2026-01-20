//
//  HomeViewModelProtocol.swift
//  Home
//
//  Created by Jamie-Rhys Edwards on 30/12/2025.
//

import Foundation
import RxCocoa
import Core

protocol HomeViewModelProtocol {
    var showCreateGoalAlert: Driver<Bool> { get }
    var showErrorAlert: Driver<Bool> { get }
    
    var errorDescription: Driver<String?> { get }
    var accountName: Driver<String> { get }
    var customerGreeting: Driver<String> { get }
    var availableBalance: Driver<String> { get }
    var totalBalance: Driver<String> { get }
    var tertiaryBalance: Driver<TertiaryBalanceType> { get }
    var transactionList: Driver<[TransactionItem]> { get }
    var selectedWeekRange: Driver<String> { get }
    
    var topUpButtonTapTrigger: PublishRelay<Void> { get }
    var quitAppButtonTapTrigger: PublishRelay<Void> { get }
    var createNewGoalButtonTapTrigger: PublishRelay<Void> { get }
    var dateSelectedTrigger: PublishRelay<Date> { get }
}


