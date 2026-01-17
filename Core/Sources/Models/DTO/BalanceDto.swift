//
//  BalanceDto.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 08/01/2026.
//

import Foundation

/// A Data Transfer Object that represents a balance for an account held with Starling Bank.
public struct BalanceDto: Codable, Equatable {
    /// `clearedBalance` is the balance of settled transactions and so does not include pending transactions.
    public let clearedBalance: CurrencyAndAmountDto
    
    /// `effectiveBalance` is the balance of settled and pending outgoing transactions. This is the balance that is
    /// typically displayed to the account holder.
    public let effectiveBalance: CurrencyAndAmountDto
    
    /// `pendingTransactions` is the balance of currently pending outgoing transactions on the account.
    public let pendingTransactions: CurrencyAndAmountDto
    
    // Following are not neaded.
    public let acceptedOverdraft: CurrencyAndAmountDto
    public let amount: CurrencyAndAmountDto?
    public let totalClearedBalance: CurrencyAndAmountDto?
    public let totalEffectiveBalance: CurrencyAndAmountDto?
    
    public init(
        clearedBalance: CurrencyAndAmountDto,
        effectiveBalance: CurrencyAndAmountDto,
        pendingTransactions: CurrencyAndAmountDto,
        acceptedOverdraft: CurrencyAndAmountDto,
        amount: CurrencyAndAmountDto?,
        totalClearedBalance: CurrencyAndAmountDto?,
        totalEffectiveBalance: CurrencyAndAmountDto?,
    ) {
        self.clearedBalance = clearedBalance
        self.effectiveBalance = effectiveBalance
        self.pendingTransactions = pendingTransactions
        self.acceptedOverdraft = acceptedOverdraft
        self.amount = amount
        self.totalClearedBalance = totalClearedBalance
        self.totalEffectiveBalance = totalEffectiveBalance
    }
}
