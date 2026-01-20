//
//  Account.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 31/12/2025.
//

import Foundation

public struct Account: Equatable {
    public let accountUid: UUID
    public let accountType: AccountType
    public let defaultCategory: UUID
    public let currency: CurrencyType
    public let createdAt: Date
    public let name: String
    public let currentlySelected: Bool
    public let feed: [FeedItem]
    public let balance: Balance
    public let savingsGoal: SavingsGoal?
    
    public init(
        accountUid: UUID,
        accountType: AccountType,
        defaultCategory: UUID,
        currency: CurrencyType,
        createdAt: Date,
        name: String,
        currentlySelected: Bool = false,
        feed: [FeedItem],
        balance: Balance,
        savingsGoal: SavingsGoal?
    ) {
        self.accountUid = accountUid
        self.accountType = accountType
        self.defaultCategory = defaultCategory
        self.currency = currency
        self.createdAt = createdAt
        self.name = name
        self.currentlySelected = currentlySelected
        self.feed = feed
        self.balance = balance
        self.savingsGoal = savingsGoal
    }
    
    public static func ==(lhs: Account, rhs: Account) -> Bool {
        return lhs.accountUid == rhs.accountUid &&
        lhs.accountType == rhs.accountType &&
        lhs.defaultCategory == rhs.defaultCategory &&
        lhs.currency == rhs.currency &&
        lhs.createdAt == rhs.createdAt &&
        lhs.name == rhs.name &&
        lhs.currentlySelected == rhs.currentlySelected &&
        lhs.feed == rhs.feed &&
        lhs.balance == rhs.balance &&
        lhs.savingsGoal == rhs.savingsGoal
    }
}
