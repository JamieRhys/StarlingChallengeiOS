//
//  HomeRepositoryProtocol.swift
//  Home
//
//  Created by Jamie-Rhys Edwards on 28/12/2025.
//

import Foundation
import Core

protocol HomeRepositoryProtocol {
    func fetchAccountHolder() async throws -> AccountHolder
    
    func fetchSettledTransactionsBetween(minDate: Date, maxDate: Date) async throws -> [FeedItem]
    
    func fetchSavingsGoal() async throws -> SavingsGoal
    
    func createSavingsGoal() async throws -> SavingsGoal
    
    func sendToSavingsGoal(amount: CurrencyAndAmount) async throws -> Bool
}
