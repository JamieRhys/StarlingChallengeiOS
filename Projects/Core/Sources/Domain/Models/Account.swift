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
    
    public init(
        accountUid: UUID,
        accountType: AccountType,
        defaultCategory: UUID,
        currency: CurrencyType,
        createdAt: Date,
        name: String,
        currentlySelected: Bool = false,
        feed: [FeedItem]
    ) {
        self.accountUid = accountUid
        self.accountType = accountType
        self.defaultCategory = defaultCategory
        self.currency = currency
        self.createdAt = createdAt
        self.name = name
        self.currentlySelected = currentlySelected
        self.feed = feed
    }
}
