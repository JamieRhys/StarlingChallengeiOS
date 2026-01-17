//
//  Balance.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 08/01/2026.
//

import Foundation

/// A Domain model that represents a balance collection for an account held with Starling Bank
public struct Balance: Equatable {
    /// `clearedBalance` is the balance of settled transactions and so does not include pending transactions.
    public let clearedBalance: CurrencyAndAmount
    
    /// `effectiveBalance` is the balance of settled and pending outgoing transactions. This is the balance that is
    /// typically shown to the account holder.
    public let effectiveBalance: CurrencyAndAmount
    
    /// `pendingTransactions` is the balance of pending outgoing transactions. 
    public let pendingTransactions: CurrencyAndAmount
    
    public init(
        clearedBalance: CurrencyAndAmount,
        effectiveBalance: CurrencyAndAmount,
        pendingTransactions: CurrencyAndAmount,
    ) {
        self.clearedBalance = clearedBalance
        self.effectiveBalance = effectiveBalance
        self.pendingTransactions = pendingTransactions
    }
    
    public static func ==(lhs: Balance, rhs: Balance) -> Bool {
        return (lhs.clearedBalance == rhs.clearedBalance) &&
        (lhs.effectiveBalance == rhs.effectiveBalance) &&
        (lhs.pendingTransactions == rhs.pendingTransactions)
    }
}
